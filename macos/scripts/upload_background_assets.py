#!/usr/bin/env python3
"""
Uploads Apple-Hosted Background Asset packs (.aar) directly to App Store Connect
via the official REST API (no `altool` required):

  1. Find or create `backgroundAssets` record (with `assetPackIdentifier`)
  2. Create `backgroundAssetVersions` record
  3. Reserve `backgroundAssetUploadFiles` slot
  4. Upload file chunks via presigned PUT `uploadOperations`
  5. Commit upload via PATCH (`uploaded: true`)

Uses only Python stdlib + system `openssl` (no pip dependencies needed).

Usage:
  python3 macos/scripts/upload_background_assets.py \
    --key-id YOUR_KEY_ID \
    --issuer-id YOUR_ISSUER_ID \
    --only book_nawawi40
"""

import argparse
import base64
import glob
import hashlib
import json
import os
import subprocess
import sys
import time
import urllib.error
import urllib.parse
import urllib.request

API_BASE = "https://api.appstoreconnect.apple.com"


def b64url(data: bytes) -> str:
    return base64.urlsafe_b64encode(data).rstrip(b"=").decode("ascii")


def der_to_raw_rs(der: bytes) -> bytes:
    if der[0] != 0x30:
        raise ValueError("Invalid DER signature header")
    idx = 2
    if der[1] & 0x80:
        idx += der[1] & 0x7F
    if der[idx] != 0x02:
        raise ValueError("Invalid DER R marker")
    r_len = der[idx + 1]
    r = der[idx + 2 : idx + 2 + r_len]
    idx += 2 + r_len
    if der[idx] != 0x02:
        raise ValueError("Invalid DER S marker")
    s_len = der[idx + 1]
    s = der[idx + 2 : idx + 2 + s_len]
    return r.lstrip(b"\x00").rjust(32, b"\x00") + s.lstrip(b"\x00").rjust(32, b"\x00")


def generate_jwt(key_id: str, issuer_id: str, p8_path: str) -> str:
    header = b64url(json.dumps({"alg": "ES256", "kid": key_id, "typ": "JWT"}).encode())
    now = int(time.time())
    payload = b64url(
        json.dumps(
            {
                "iss": issuer_id,
                "iat": now,
                "exp": now + 900,
                "aud": "appstoreconnect-v1",
            }
        ).encode()
    )
    signing_input = f"{header}.{payload}".encode("ascii")
    proc = subprocess.run(
        ["openssl", "dgst", "-sha256", "-sign", p8_path],
        input=signing_input,
        capture_output=True,
        check=True,
    )
    return f"{header}.{payload}.{b64url(der_to_raw_rs(proc.stdout))}"


def api_request(token: str, method: str, url: str, body: dict | None = None) -> tuple[int, dict]:
    headers = {
        "Authorization": f"Bearer {token}",
        "Content-Type": "application/json",
    }
    data = json.dumps(body).encode("utf-8") if body is not None else None
    req = urllib.request.Request(url, data=data, headers=headers, method=method)
    try:
        with urllib.request.urlopen(req) as resp:
            raw = resp.read().decode("utf-8")
            return resp.status, json.loads(raw) if raw else {}
    except urllib.error.HTTPError as e:
        raw = e.read().decode("utf-8")
        try:
            parsed = json.loads(raw)
        except Exception:
            parsed = {"raw": raw}
        return e.code, parsed


def find_or_create_asset_pack(token: str, apple_id: str, pack_id: str) -> str | None:
    # 1. Try creating first
    create_payload = {
        "data": {
            "type": "backgroundAssets",
            "attributes": {"assetPackIdentifier": pack_id},
            "relationships": {
                "app": {"data": {"type": "apps", "id": apple_id}},
            },
        }
    }
    status, resp = api_request(token, "POST", f"{API_BASE}/v1/backgroundAssets", create_payload)
    if status in (200, 201) and resp.get("data", {}).get("id"):
        print(f"  [OK] Created backgroundAssets record: {resp['data']['id']}")
        return resp["data"]["id"]

    # 2. If already exists (409), list all backgroundAssets for the app (avoiding Apple's filter bug)
    if status == 409:
        url = f"{API_BASE}/v1/apps/{apple_id}/backgroundAssets?limit=200"
        while url:
            l_status, l_resp = api_request(token, "GET", url)
            if l_status != 200:
                print(f"  [ERR] Failed to list backgroundAssets (HTTP {l_status}): {json.dumps(l_resp)}")
                return None
            for item in l_resp.get("data", []):
                if item.get("attributes", {}).get("assetPackIdentifier") == pack_id:
                    print(f"  [OK] Found existing backgroundAssets record: {item['id']}")
                    return item["id"]
            url = l_resp.get("links", {}).get("next")
        print(f"  [ERR] Record reported 409 but not found in app list for {pack_id}")
        print(f"        409 response: {json.dumps(resp)}")
        return None

    print(f"  [ERR] POST /v1/backgroundAssets failed (HTTP {status}): {json.dumps(resp)}")
    return None


def create_version(token: str, bg_asset_id: str) -> str | None:
    payload = {
        "data": {
            "type": "backgroundAssetVersions",
            "relationships": {
                "backgroundAsset": {
                    "data": {"type": "backgroundAssets", "id": bg_asset_id}
                }
            },
        }
    }
    status, resp = api_request(token, "POST", f"{API_BASE}/v1/backgroundAssetVersions", payload)
    if status in (200, 201) and resp.get("data", {}).get("id"):
        vid = resp["data"]["id"]
        print(f"  [OK] Created version: {vid}")
        return vid
    print(f"  [ERR] POST /v1/backgroundAssetVersions failed (HTTP {status}): {json.dumps(resp)}")
    return None


def upload_aar_direct(token: str, version_id: str, aar_path: str) -> bool:
    file_name = os.path.basename(aar_path)
    file_size = os.path.getsize(aar_path)

    # Reserve upload slot
    reserve_payload = {
        "data": {
            "type": "backgroundAssetUploadFiles",
            "attributes": {
                "assetType": "ASSET",
                "fileName": file_name,
                "fileSize": file_size,
            },
            "relationships": {
                "backgroundAssetVersion": {
                    "data": {"type": "backgroundAssetVersions", "id": version_id}
                }
            },
        }
    }
    status, resp = api_request(
        token, "POST", f"{API_BASE}/v1/backgroundAssetUploadFiles", reserve_payload
    )
    if status not in (200, 201):
        print(f"  [ERR] POST /v1/backgroundAssetUploadFiles failed (HTTP {status}): {json.dumps(resp)}")
        return False

    upload_file_id = resp["data"]["id"]
    operations = resp["data"]["attributes"].get("uploadOperations", [])
    if not operations:
        print(f"  [ERR] No uploadOperations returned: {json.dumps(resp)}")
        return False

    # Upload chunks + compute MD5 checksum
    md5 = hashlib.md5()
    with open(aar_path, "rb") as f:
        while True:
            chunk = f.read(1024 * 1024)
            if not chunk:
                break
            md5.update(chunk)

        for idx, op in enumerate(operations, start=1):
            method = op["method"]
            url = op["url"]
            offset = op["offset"]
            length = op["length"]
            req_headers = {h["name"]: h["value"] for h in op.get("requestHeaders", [])}

            f.seek(offset)
            payload_bytes = f.read(length)
            req = urllib.request.Request(url, data=payload_bytes, headers=req_headers, method=method)
            try:
                with urllib.request.urlopen(req) as put_resp:
                    if put_resp.status not in (200, 201, 204):
                        print(f"  [ERR] Chunk {idx}/{len(operations)} returned HTTP {put_resp.status}")
                        return False
            except urllib.error.HTTPError as e:
                print(f"  [ERR] Chunk {idx}/{len(operations)} failed HTTP {e.code}: {e.read().decode('utf-8', 'ignore')}")
                return False

    # Commit upload
    commit_payload = {
        "data": {
            "type": "backgroundAssetUploadFiles",
            "id": upload_file_id,
            "attributes": {
                "uploaded": True,
                "sourceFileChecksum": md5.hexdigest(),
            },
        }
    }
    c_status, c_resp = api_request(
        token, "PATCH", f"{API_BASE}/v1/backgroundAssetUploadFiles/{upload_file_id}", commit_payload
    )
    if c_status in (200, 201):
        print(f"  [OK] Uploaded & committed {file_name} ({file_size} bytes)")
        return True

    # Retry without sourceFileChecksum if API expects sourceFileChecksums
    commit_payload["data"]["attributes"] = {"uploaded": True}
    c_status2, c_resp2 = api_request(
        token, "PATCH", f"{API_BASE}/v1/backgroundAssetUploadFiles/{upload_file_id}", commit_payload
    )
    if c_status2 in (200, 201):
        print(f"  [OK] Uploaded & committed {file_name} ({file_size} bytes)")
        return True

    print(f"  [ERR] Commit PATCH failed (HTTP {c_status}): {json.dumps(c_resp)} / (HTTP {c_status2}): {json.dumps(c_resp2)}")
    return False


def main() -> int:
    parser = argparse.ArgumentParser()
    parser.add_argument("--key-id", required=True)
    parser.add_argument("--issuer-id", required=True)
    parser.add_argument("--apple-id", default="6849822188")
    parser.add_argument("--only", help="Optional single pack name (e.g. book_nawawi40)")
    parser.add_argument("--p8-path", help="Optional explicit path to AuthKey_<KEY_ID>.p8")
    args = parser.parse_args()

    p8_path = args.p8_path or os.path.expanduser(
        f"~/.appstoreconnect/private_keys/AuthKey_{args.key_id}.p8"
    )
    if not os.path.isfile(p8_path):
        print(f"ERROR: .p8 key not found at {p8_path}", file=sys.stderr)
        return 1

    repo_root = os.path.abspath(os.path.join(os.path.dirname(__file__), "../.."))
    assets_dir = os.path.join(repo_root, "build/macos/background_assets")
    pattern = os.path.join(assets_dir, f"{args.only}.aar" if args.only else "*.aar")
    aar_files = sorted(glob.glob(pattern))
    if not aar_files:
        print(f"ERROR: No .aar files matched {pattern}", file=sys.stderr)
        return 1

    token = generate_jwt(args.key_id, args.issuer_id, p8_path)
    failed = []

    for aar_path in aar_files:
        pack_name = os.path.splitext(os.path.basename(aar_path))[0]
        pack_id = pack_name.replace("_", "-")

        print(f"=== [{pack_name}] ({pack_id}) ===")
        bg_asset_id = find_or_create_asset_pack(token, args.apple_id, pack_id)
        if not bg_asset_id:
            failed.append(pack_name)
            continue

        version_id = create_version(token, bg_asset_id)
        if not version_id:
            failed.append(pack_name)
            continue

        if not upload_aar_direct(token, version_id, aar_path):
            failed.append(pack_name)

    print(f"\nDone: {len(aar_files) - len(failed)}/{len(aar_files)} succeeded.")
    if failed:
        print("Failed:", ", ".join(failed))
        return 1
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
