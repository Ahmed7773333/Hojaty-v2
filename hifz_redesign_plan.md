# Hojaty Hifz ("حِفظي") — Complete Redesign & 114-Surah Roadmap Plan

> [!IMPORTANT]
> **Planning Phase Only (Zero Code Modified):** This document defines the complete product, UX/UI, data/JSON, voice-recording, and notification architecture to replace the over-complicated `lib/features/hifz` implementation with a clean, station-based memorization journey across **all 114 Surahs**, styled natively in Hojaty's Emerald, Gold, Light, and AMOLED Liquid-Glass design system.

---

## 1. Diagnosis: Reference App vs. Current `lib/features/hifz`

### 1.1 Why the Current Feature Feels Complicated & Broken
1. **No Station/Day Hierarchy ("المحطات والأيام"):** [hifz_tracks.json](file:///Users/a1/Projects/ana_osaly/assets/data/hifz_tracks.json) only defines 5 flat tracks using raw `start_global_ayah + daily_target_ayahs` math. Users have no thematic milestones (`محطات`), no daily checklist (`الأيام`), and no structured road for the other 109 Surahs.
2. **Overloaded Studio UI:** [HifzStudioScreen](file:///Users/a1/Projects/ana_osaly/lib/features/hifz/presentation/screens/hifz_studio_screen.dart) and [SmartLoopDock](file:///Users/a1/Projects/ana_osaly/lib/features/hifz/presentation/widgets/smart_loop_dock.dart) stack 4 dense rows of chips, steppers, and phase bars (~35% of viewport height) while omitting core daily needs shown in the video.
3. **Missing Essential Memorization Tools from the Video:**
   - **No Voice Recording (`تسجيلاتي`)** to recite from memory, listen back, and compare with the Sheikh.
   - **No Per-Ayah Tafsir (`📖 التفسير`)** inside the memorization view, even though [quran_pages.json](file:///Users/a1/Projects/ana_osaly/assets/data/quran_pages.json) already bundles full offline Tafsir for every verse!
   - **No Full-Surah Listening CTA (`استماع للسورة كاملة`)** on the Surah dashboard.
   - **No 3-Tab Station View (`الآيات` | `المصحف` | `الأيام`)** or one-tap **"Mark Entire Station Complete" (`تحديد المحطة كاملة`)**.
   - **No Dedicated Hifz Notification Journey** tied to the user's active Surah, Station, and Day.
4. **Duplicate Verse-End Glyph Bug:** [FocusAyahCard](file:///Users/a1/Projects/ana_osaly/lib/features/hifz/presentation/widgets/focus_ayah_card.dart#L178) appends `QuranTextHelper.getVerseEndSymbol(...)` onto `versesContent`, which in `quran_pages.json` already ends with a `Hafs Smart` ornate verse marker glyph—producing double verse markers.
5. **Fragmented Per-Ayah Review Spam:** Scheduling Leitner reviews per individual `global_ayah_id` floods `dueReviews` with dozens of disconnected verses instead of reviewing cohesive **Daily Wird units (`اليوم ١: الآيات ١–٧`)**.

### 1.2 Feature Parity & Hojaty Upgrade Matrix

| Capability | Reference Video App ("حفظ سورة البقرة") | Current `lib/features/hifz` | New Hojaty "حِفظي" Redesign |
| :--- | :--- | :--- | :--- |
| **Surah Coverage** | Surah Al-Baqarah only | 5 flat tracks + manual slider | **All 114 Surahs**, each with its own curated Station & Day Road |
| **Surah Dashboard** | `% التقدم` + `% ثبات الحفظ` ring, 3 stats, Start CTA, Full-Surah Play, `مراجعة اليوم`, Stations list | Generic Hero Card + Carousel + Quick Loop | Clean Surah Road Dashboard in Hojaty Emerald/Gold/AMOLED + Liquid Glass |
| **Station Screen** | 3 clean tabs: `الآيات` \| `المصحف` \| `الأيام` + `0/N` + Share | Cluttered single Studio + 4-row `SmartLoopDock` | **3 clean tabs (`الآيات` \| `المصحف` \| `الأيام`)** + sleek inline Day controls |
| **Ayah Cards** | Verse badge, clean script, `📖 التفسير`, Share/Copy | Dimmed cards, double end-symbol bug, no Tafsir | Crisp `Hafs Smart` text, `📖 التفسير` sheet (from `quran_pages.json`), Share/Copy, optional 1-tap Hide/Reveal mask |
| **Audio Controls** | Day Play/Pause, Loop toggle, Full-Surah listen, Maher Al-Muaiqly | Complex queue chips (`ربط`, `سكتة`, `Range×`) | Simple Day Play + Loop (`1×/3×/5×/∞`) + single-ayah tap + **Maher Al-Muaiqly** & memorization reciters + optional "Advanced Loop" |
| **Voice Recording (`تسجيلاتي`)** | Record per Day, timer/waveform, local list, play, share, delete | Missing | **Full `تسجيلاتي` sheet per Day** + **"Compare with Sheikh" (`قارن مع القارئ`)** using native OS recorder (zero extra packages) |
| **Spaced Review (`مراجعة اليوم`)** | Clean card on dashboard (`لا توجد مراجعات مستحقة اليوم 🎉` or due list) | Per-ayah radar card (disappears/spams) | Always-visible `مراجعة اليوم` card reviewing **completed Days** (`+1d, +3d, +7d, +14d, +30d`) driving `ثبات الحفظ %` |
| **Notifications** | Single daily time toggle (`8:00 PM`) | None | **4-Pillar Smart Notification System** (Custom time **or Prayer-linked** e.g. post-Fajr, Due Review alert, Evening streak nudge, Deep-link to Day) |

---

## 2. Leveraging Hojaty's Existing JSONs & Native Infrastructure

Following the core efficiency ladder (*Reuse what is already in the codebase → Native platform features → Zero unnecessary dependencies*):

1. **[assets/data/quran_pages.json](file:///Users/a1/Projects/ana_osaly/assets/data/quran_pages.json) + [PageDataModel](file:///Users/a1/Projects/ana_osaly/lib/features/quran/data/models/page_data_model.dart):**
   - `versesContent` → Crisp `Hafs Smart` Uthmani rendering for Ayah cards (used directly without appending a duplicate verse number symbol).
   - `versesContentEmaly` → Clean plain-Arabic text for Sharing, Copying, Search, and Notification previews.
   - `tafseer` → Instant 100% offline Tafsir bottom sheet (`📖 التفسير`) on every Ayah card—zero network calls or duplicate Tafsir JSONs.
   - `versesBounds` + [MushafPageImageResolver](file:///Users/a1/Projects/ana_osaly/lib/features/quran/constants/mushaf_page_image_resolver.dart) + [MushafNightModePageWidget](file:///Users/a1/Projects/ana_osaly/lib/features/quran/presentation/widgets/mushaf_night_mode_page_widget.dart) → Renders the exact Mushaf page in the `المصحف` tab with active-day/active-ayah golden highlight in Light, Dark Emerald, and AMOLED modes.
2. **[QuranConstants](file:///Users/a1/Projects/ana_osaly/lib/features/quran/constants/quran_constants.dart):**
   - `surahMap` (all 114 Surahs metadata), `pageInfo` (exact verse boundaries per Mushaf page), `juz`, and `hezbs` (exact Rub' boundaries).
3. **Audio & Caching Reuse:**
   - [RadioAudioPlayerService](file:///Users/a1/Projects/ana_osaly/lib/features/radio/services/radio_audio_player_service.dart) / EveryAyah full-surah stream powers `▶ استماع للسورة كاملة`.
   - [AudioCacheManager](file:///Users/a1/Projects/ana_osaly/lib/features/hifz/data/datasources/audio_cache_manager.dart) + [HifzAudioHandler](file:///Users/a1/Projects/ana_osaly/lib/features/hifz/engine/hifz_audio_handler.dart) power offline-cached Day playback, loop repetition, and background lock-screen controls.
   - Add **Maher Al-Muaiqly (`MaherAlMuaiqly128kbps` / `ar.mahermuaiqly`)** to [ReciterRegistry](file:///Users/a1/Projects/ana_osaly/lib/features/hifz/data/models/reciter_registry.dart) as featured alongside Al-Husary (Muallim & Murattal), Al-Minshawi, and Al-Afasy.
4. **Native Recording via Existing `com.wolfdev.hojaty/hifz_platform` Channel (Zero New Packages):**
   - Extend [HifzPlatformChannel](file:///Users/a1/Projects/ana_osaly/lib/features/hifz/engine/hifz_platform_channel.dart) in [MainActivity.kt](file:///Users/a1/Projects/ana_osaly/android/app/src/main/kotlin/com/wolfdev/hojaty/MainActivity.kt) (`MediaRecorder` AAC/M4A + amplitude polling) and [AppDelegate.swift](file:///Users/a1/Projects/ana_osaly/ios/Runner/AppDelegate.swift) (`AVAudioRecorder` M4A + metering) to record user recitations locally in `{ApplicationDocumentsDirectory}/hifz_recordings/` and play them back with `just_audio`.
5. **Native Notification Engine Reuse:**
   - Extend [LocalNotificationService](file:///Users/a1/Projects/ana_osaly/lib/core/utils/local_notification_service.dart), [HojatyAlarmScheduler.kt](file:///Users/a1/Projects/ana_osaly/android/app/src/main/kotlin/com/wolfdev/hojaty/HojatyAlarmScheduler.kt), [HojatyBootReceiver.kt](file:///Users/a1/Projects/ana_osaly/android/app/src/main/kotlin/com/wolfdev/hojaty/HojatyBootReceiver.kt), and [HojatyNotificationManager.swift](file:///Users/a1/Projects/ana_osaly/ios/Runner/HojatyNotificationManager.swift)—inheriting exact alarms, Android 13+/14+ permissions, reboot persistence, and notification action buttons.

---

## 3. User Experience & Screen Architecture ("Hojaty Style")

```mermaid
flowchart TD
    Hub["HifzHubScreen (حِفظي - All 114 Surahs)"] -->|"Tap Active Hero or Any Surah"| Road["HifzSurahRoadScreen (مسار السورة)"]
    Hub -->|"Tap Bell / Gear"| Settings["HifzSettingsSheet (القارئ والتذكير)"]
    Road -->|"Tap ابدأ حفظ السورة or Station Card"| Station["HifzStationScreen (المحطة)"]
    Road -->|"Tap استماع للسورة كاملة"| FullAudio["Inline Full-Surah Audio Player"]
    Road -->|"Tap مراجعة اليوم"| ReviewSession["HifzStationScreen (Review Mode)"]
    Station --> TabAyahs["Tab 1: الآيات (Grouped by Day)"]
    Station --> TabMushaf["Tab 2: المصحف (Scoped Mushaf Page)"]
    Station --> TabDays["Tab 3: الأيام (Day Checklist + Complete Station)"]
    TabAyahs -->|"Tap 📖 التفسير"| TafsirSheet["HifzAyahTafsirSheet (Offline Tafsir)"]
    TabAyahs -->|"Tap 🎙 تسجيلاتي"| RecordSheet["HifzRecordingsSheet (Record & Compare)"]
```

> [!TIP]
> **LTR-First & Hojaty Visual Identity:** Every screen is built **LTR-first** using `Row`/`EdgeInsetsDirectional` so Flutter's localization mirrors Arabic (`RTL`) and English (`LTR`) natively without hardcoded flips. Surfaces use `LiquidGlassBackdrop`, `LiquidGlassContainer`, `AppColors` (Emerald `#1B3B36`, Accent Gold `#CCA142`, Light `#F9FBFB`, AMOLED `#000000`), `Noto Kufi Arabic` for UI, and `Hafs Smart` for Quranic verses.

### Screen 1: `HifzHubScreen` (Main Bottom-Nav Tab — 114-Surah Directory)
- **Top Bar:** Title `حِفظي`, Streak flame badge (`🔥 X`), Notification Bell (`🔔`), and Settings/Storage icon (`⚙️`).
- **Active Surah Resume Card (Pinned at Top when a Surah is in progress):**
  - Shows active Surah name (e.g., `سورة البقرة`), circular progress ring (`%`), current Station & Day (`المحطة ١ • اليوم ٢`), and two quick buttons: `تابع الحفظ` (opens directly into `HifzSurahRoadScreen` or active Day) + `تغيير السورة`.
  - If due reviews exist across any Surah, shows a compact gold `مراجعة اليوم (X)` alert pill right inside or beneath the card.
- **Search & Smart Filter Chips:**
  - Search input by Surah name or number.
  - Filter chips: `الكل (١١٤)` | `قيد الحفظ` | `مكتملة` | `سور مختارة` (البقرة، الكهف، يس، الملك، الرحمن، الواقعة) | `جزء عمّ` | `جزء تبارك`.
- **All-114 Surahs Road List:**
  - Clean cards for every Surah `1..114` showing:
    - Surah number emblem, Surah name, Meccan/Medinan tag, Ayah count.
    - **Road Pill:** `X محطات • Y أيام` (e.g., `١٠ محطات • ٤٠ يوماً` for Al-Baqarah; `٣ محطات • ٦ أيام` for Al-Mulk; `محطة واحدة • يوم واحد` for Al-Ikhlas).
    - Progress bar & percentage badge (`0%` → `100% ✓`).

### Screen 2: `HifzSurahRoadScreen` (Surah Journey Dashboard — Video `0:02–0:06`)
- **AppBar:** Back button, Surah title (`حفظ سورة البقرة`) + subtitle (`خطة متكاملة في ٤٠ يوماً`), Reminder Bell (`🔔`), Settings (`⚙️`).
- **Hero Progress Card (`LiquidGlassContainer` with Hojaty Emerald & Gold Ring):**
  - Circular progress ring displaying **`% التقدم في الخطة`** (`completedDays / totalDays`).
  - Secondary metric underneath: **`ثبات الحفظ %`** (calculated from the Leitner mastery level of completed Days).
- **3-Column Summary Strip:**
  - `أيام مكتملة` (`0 / 40`) | `مدة الخطة` (`40 يوماً`) | `محطات` (`10`).
- **Primary & Secondary Action Buttons:**
  1. **`▶ ابدأ حفظ السورة`** (or **`▶ تابع حفظ اليوم X`** once started) — prominent gold/emerald `CustomElevatedButton` jumping straight to the next incomplete Day.
  2. **`▶ استماع للسورة كاملة`** — outlined glass button with inline spinner/pause state and caption `القارئ: ماهر المعيقلي` (or user's selected reciter).
- **`مراجعة اليوم` (Today's Review Card):**
  - Always visible for reassurance:
    - **When caught up:** Checkmark illustration + `لا توجد مراجعات مستحقة اليوم 🎉`.
    - **When due:** Lists due Day chunks (e.g., `اليوم ١: الآيات ١–٧`) with `[ راجع الآن ]` + `[ أتممت المراجعة ✓ ]`.
- **Vertical Stations Road (`المحطات`):**
  - Ordered list of `HifzStationRoadCard` widgets:
    - Station index badge (`1..N`, turns gold `✓` when complete).
    - Title: `المحطة ١: طريق الهداية`.
    - Subtitle: `الآيات ١–٢٠ • الأيام ١–٣`.
    - Trailing progress: `٠/٣ أيام` + sleek linear progress bar + chevron.

### Screen 3: `HifzStationScreen` (3-Tab Milestone View — Video `0:07–1:25`)
- **Header:** Back button, Station Title (`طريق الهداية`), Subtitle (`الآيات ١–٢٠ • الأيام ١–٣`), Completion pill (`0/3`), and Share Progress icon (`📤`).
- **Segmented 3-Tab Switcher:** **`الآيات` | `المصحف` | `الأيام`**
  1. **Tab 1 — `الآيات` (Ayahs Grouped by Day):**
     - **Day Header Card (`اليوم ١ • الآيات ١–٧ (٧ آيات)`):**
       - `▶ / ⏸` Play/Pause this Day's ayahs sequentially.
       - `🔁` Loop toggle pill: cycles `بدون تكرار` → `تكرار ٣×` → `تكرار ٥×` → `تكرار ∞` (clean single badge, zero clutter!).
       - `👁` Self-Test Hide/Reveal toggle: masks the ayahs of this Day so the user can recite from memory and tap any card to verify.
       - `🎙` Voice Recording button (`تسجيلاتي`): shows badge count (e.g., `🎙 1`) when recordings exist for this Day.
       - `✓` Quick Day Complete toggle circle right on the Day header as well!
     - **Ayah Cards (`HifzDayAyahCard`):**
       - Top row: `الآية X` badge + single-ayah Play icon + Share/Copy icon (`📤` sharing clean text via `share_plus`).
       - Body: Crisp `Hafs Smart` Quranic text (auto-highlighted with golden border while playing; smoothly masked if `👁` Self-Test is active, with 1-tap reveal).
       - Footer: **`📖 التفسير`** button opening `HifzAyahTafsirSheet` with the verse's Tafsir from `quran_pages.json`.
  2. **Tab 2 — `المصحف` (Authentic Mushaf View — Video `0:09, 0:16, 1:21`):**
     - Displays the Mushaf page(s) containing the active Day's verses (supporting Light parchment, Dark Emerald night shader, and AMOLED).
     - Highlights the Day's verse bounds (and active playing verse) using `QuranVerseHighlightPainter` + masks bounds when `👁` Self-Test is toggled.
     - Footer caption inside page frame: `اليوم ١ • الآيات ١–٧ (٧ آيات)`.
     - Bottom Day Navigator Bar: `<  اليوم ١ (١ / ٣)  >` + compact `▶` Play, `🔁` Loop, and `🎙` Record buttons.
  3. **Tab 3 — `الأيام` (Days Checklist — Video `0:18, 1:19, 1:24`):**
     - Clean list of `HifzDayChecklistTile` cards for each Day in the Station (`اليوم ١ — الآيات ١–٧ • ٧ آيات`).
     - Tap circle (`○` / `✓`) to mark/unmark the Day complete; tap row body to jump directly to that Day in `الآيات`.
     - Bottom full-width button: **`✓ تحديد المحطة كاملة`** (marks all Days in the Station complete with subtle celebratory feedback and schedules spaced reviews).

### Bottom Sheet: `HifzRecordingsSheet` (`تسجيلاتي` — Video `0:56–1:16` + Hojaty Upgrade)
- Header: `تسجيلاتي` + `اليوم ٣٦ • الآيات ٢٦٢–٢٦٦ (٥ آيات)`.
- Prompt: `سجّل تلاوتك من حفظك، ثم استمع لنفسك وقارن مع القارئ.`
- Central Record Button (`🎙 ابدأ التسجيل`) → requests mic permission → live `MM:SS` timer + animated waveform bars + red `⏹ إيقاف التسجيل`.
- Saved Recordings List for that Day:
  - Title (`تسجيل ١ • ٠٠:١٤`) + date/time.
  - Actions: **Play/Pause (`▶`)**, **Compare with Sheikh (`🎧 قارن`)** *(plays user recording followed by or switchable with the Sheikh's recitation of the same Day)*, **Share (`🔗`)**, and **Delete (`🗑`)**.

---

## 4. Data & JSON Schema (`hifz_surah_roads.json` + `hifz.db` v2)

### 4.1 Lightweight Curated Roads Asset: `assets/data/hifz_surah_roads.json`
Because verse text, Mushaf page numbers, bounds, and Tafsir already live in `assets/data/quran_pages.json` and `QuranConstants`, `hifz_surah_roads.json` **never duplicates Quran text**. It stores only the structured Road for all 114 Surahs (~110 KB total):

```json
{
  "version": 1,
  "surahs": [
    {
      "surah_id": 2,
      "total_days": 40,
      "stations": [
        {
          "index": 1,
          "title_ar": "طريق الهداية",
          "title_en": "The Path of Guidance",
          "start_ayah": 1,
          "end_ayah": 20,
          "days": [
            { "day": 1, "start_ayah": 1, "end_ayah": 7 },
            { "day": 2, "start_ayah": 8, "end_ayah": 14 },
            { "day": 3, "start_ayah": 15, "end_ayah": 20 }
          ]
        }
      ]
    }
  ]
}
```

> [!NOTE]
> **Mathematical Integrity Rule:** Every Surah entry in `hifz_surah_roads.json` will be validated by a self-check test verifying: (1) all 114 Surahs (`1..114`) exist, (2) Day `1` starts at Ayah `1` and the final Day ends at `QuranConstants.surahMap[id]!.ayahCount`, and (3) every Day and Station forms a contiguous, gap-free, overlap-free sequence (fixing the Day 34/36 off-by-one gap visible in the reference video!).

### 4.2 SQLite Schema (`hifz.db` Migration `v1 → v2`)
Clean, minimal tables in [HifzLocalDao](file:///Users/a1/Projects/ana_osaly/lib/features/hifz/data/datasources/hifz_local_dao.dart):
1. `surah_journeys`: `surah_id (PK)`, `is_active (0/1)`, `started_at`, `last_opened_at`, `completed_at`. *(Allows memorizing multiple Surahs over time without losing progress when switching!)*
2. `completed_days`: `surah_id`, `day_number` *(composite PK)*, `station_index`, `completed_at`, `mastery_box (1..5)`, `last_reviewed_at`, `next_review_at (INDEXED)`.
   - **Retention (`ثبات الحفظ %`) Formula:** Average mastery weight of all completed Days in the Surah (`Box 1 = 40%`, `Box 2 = 60%`, `Box 3 = 75%`, `Box 4 = 90%`, `Box 5 = 100%`, minus `15%` penalty if overdue for review). New completions start strong and climb to `100%` as `مراجعة اليوم` reviews are completed!
3. `day_recordings`: `id (PK)`, `surah_id`, `day_number`, `file_path`, `duration_ms`, `created_at`.
4. `hifz_activity_logs`, `cached_audio_entries`, `hifz_preferences` *(retained from `v1` for streaks, offline LRU audio cache, reciter, and reminder settings)*.

---

## 5. Complete 114-Surah Road Catalog (`قائمة جميع السور ومساراتها`)

### 5.1 Design Pacing Principles Across All 114 Surahs
Every Surah's road aligns daily stops with **natural thematic shifts, Mushaf page endings (`QuranConstants.pageInfo`), and Rub' boundaries (`QuranConstants.hezbs`)**—never slicing mid-sentence or splitting a short story in half:
- **Long Surahs (100+ ayahs / 15–49 pages):** `~half-page to 1 page per day` (`5–10 ayahs/day`, shorter `3–5 ayahs/day` on dense legal verses like *Ayat Al-Dayn* `2:282`), grouped into `4–10` named thematic Stations (`3–6 days` per Station).
- **Medium Surahs (30–99 ayahs / 3–14 pages):** `~6–12 ayahs/day` (or `10–15` for short rhythmic Meccan verses like *Ash-Shu'ara*, *As-Saffat*, *Ar-Rahman*, *Al-Waqi'ah*), grouped into `2–5` thematic Stations (`2–4 days` per Station).
- **Short Meccan / Medinan Surahs (15–29 ayahs):** `1–2 Stations`, `2–4 Days` (`~5–10 ayahs/day`).
- **Very Short Surahs (3–14 ayahs, Juz Amma):** `1 Station` (`محطة واحدة`), `1–2 Days` (complete short Surah in 1 focused day, or 2 days for `11–14` dense verses like *Al-Jumu'ah*, *Al-Munafiqun*, *At-Talaq*, *At-Tahrim*, *Al-Mumtahanah*).

### 5.2 Deep-Dive Example: Surah Al-Baqarah (10 Stations • 40 Days — Verified Gap-Free)

| المحطة (Station) | العنوان الموضوعي (Thematic Title) | الآيات (Ayahs) | الأيام (Days) | تقسيم الأوراد اليومية (Daily Slices) |
| :---: | :--- | :---: | :---: | :--- |
| **١** | **طريق الهداية** (أصناف الناس مع الوحي) | `1 – 20` | `1 – 3` (٣ أيام) | د١: `1–7` • د٢: `8–14` • د٣: `15–20` |
| **٢** | **بداية قصة الإنسان** (العبودية واستخلاف آدم) | `21 – 39` | `4 – 6` (٣ أيام) | د٤: `21–27` • د٥: `28–33` • د٦: `34–39` |
| **٣** | **دروس من بني إسرائيل** (العهود ومواقف القلوب) | `40 – 103` | `7 – 12` (٦ أيام) | د٧: `40–52` • د٨: `53–61` • د٩: `62–73` • د١٠: `74–83` • د١١: `84–93` • د١٢: `94–103` |
| **٤** | **مدرسة إبراهيم عليه السلام** (الابتلاء وبناء البيت) | `104 – 141` | `13 – 16` (٤ أيام) | د١٣: `104–113` • د١٤: `114–123` • د١٥: `124–132` • د١٦: `133–141` |
| **٥** | **تحويل القبلة** (استقلال الأمة الوسط) | `142 – 152` | `17 – 18` (يومان) | د١٧: `142–147` • د١٨: `148–152` |
| **٦** | **الصبر والابتلاء** (التوحيد وحقيقة البر) | `153 – 177` | `19 – 22` (٤ أيام) | د١٩: `153–162` • د٢٠: `163–169` • د٢١: `170–176` • د٢٢: `177` (آية البر الكبرى + تثبيت) |
| **٧** | **تشريعات الحياة والحج** (القصاص، الصيام، الحج) | `178 – 203` | `23 – 27` (٥ أيام) | د٢٣: `178–182` • د٢٤: `183–187` • د٢٥: `188–195` • د٢٦: `196–199` • د٢٧: `200–203` |
| **٨** | **صراع الخير والشر وبناء الأسرة** | `204 – 242` | `28 – 32` (٥ أيام) | د٢٨: `204–214` • د٢٩: `215–221` • د٣٠: `222–228` • د٣١: `229–234` • د٣٢: `235–242` |
| **٩** | **أعظم آية في القرآن** (طالوت وآية الكرسي ودلائل الإحياء) | `243 – 261` | `33 – 35` (٣ أيام) | د٣٣: `243–251` • د٣٤: `252–256` (آية الكرسي) • د٣٥: `257–261` |
| **١٠** | **ختام الإيمان** (الإنفاق، الربا، آية الدَّين، خواتيم البقرة) | `262 – 286` | `36 – 40` (٥ أيام) | د٣٦: `262–266` • د٣٧: `267–271` • د٣٨: `272–277` • د٣٩: `278–282` (آية الدين) • د٤٠: `283–286` |

### 5.3 Master Road Table for All 114 Surahs (`1` Al-Fatihah → `114` An-Nas)

| # | السورة (Surah) | الآيات | الصفحات | المحطات | الأيام | محطات المسار الموضوعية (Thematic Road Stations) |
| :-: | :--- | :-: | :-: | :-: | :-: | :--- |
| 1 | الفاتحة (Al-Fatihah) | 7 | 1 | 1 | 1 | ١: أم الكتاب ومناجاة العبد لربه (1–7) |
| 2 | البقرة (Al-Baqarah) | 286 | 2–49 | 10 | 40 | ١: طريق الهداية • ٢: قصة الإنسان • ٣: بنو إسرائيل • ٤: مدرسة إبراهيم • ٥: تحويل القبلة • ٦: الصبر والبر • ٧: التشريعات والحج • ٨: الأسرة والمجتمع • ٩: آية الكرسي ودلائل القدرة • ١٠: الإنفاق وخواتيم الإيمان |
| 3 | آل عمران (Aal-Imran) | 200 | 50–76 | 8 | 27 | ١: الثبات على الوحي (1–32) • ٢: اصطفاء مريم وعيسى (33–63) • ٣: محاجة أهل الكتاب (64–92) • ٤: الاعتصام وحبل الله (93–120) • ٥: دروس بدر وأُحد (121–155) • ٦: التوكل والشهداء (156–179) • ٧: سنن الابتلاء (180–189) • ٨: تفكر أولي الألباب (190–200) |
| 4 | النساء (An-Nisa) | 176 | 77–106 | 8 | 28 | ١: حقوق اليتامى والمواريث (1–14) • ٢: تزكية الأسرة والمحرمات (15–33) • ٣: القوامة والإحسان (34–57) • ٤: الأمانات والتحاكم للشرع (58–70) • ٥: نصرة المستضعفين (71–104) • ٦: العدل وكشف النفاق (105–134) • ٧: القسط والصدق (135–152) • ٨: رسل الله وختام المواريث (153–176) |
| 5 | المائدة (Al-Ma'idah) | 120 | 106–127 | 6 | 20 | ١: الوفاء بالعقود والطيبات (1–11) • ٢: مواثيق أهل الكتاب (12–26) • ٣: ابنا آدم وحفظ النفس (27–43) • ٤: الحكم بما أنزل الله (44–66) • ٥: البلاغ والولاء وحفظ الأيمان (67–108) • ٦: يوم يجمع الله الرسل والمائدة (109–120) |
| 6 | الأنعام (Al-An'am) | 165 | 128–150 | 6 | 22 | ١: دلائل التوحيد في الكون (1–35) • ٢: مفاتح الغيب والإنعام (36–73) • ٣: حجة إبراهيم وموكب الأنبياء (74–94) • ٤: فالق الحب والنوى (95–117) • ٥: بطلان تشريعات الجاهلية (118–150) • ٦: الوصايا العشر والصراط المستقيم (151–165) |
| 7 | الأعراف (Al-A'raf) | 206 | 151–176 | 7 | 26 | ١: خلق آدم وعداوة إبليس (1–30) • ٢: زينة الله ومشاهد الآخرة والأعراف (31–58) • ٣: نوح وهود وصالح ولوط وشعيب (59–102) • ٤: موسى وفرعون والسحرة (103–137) • ٥: ميقات موسى والألواح (138–171) • ٦: عهد الفطرة والغفلة (172–188) • ٧: التوحيد وآداب الاستماع للقرآن (189–206) |
| 8 | الأنفال (Al-Anfal) | 75 | 177–186 | 4 | 10 | ١: صفات المؤمنين ويوم بدر (1–19) • ٢: الاستجابة لله وأسباب النصر (20–40) • ٣: غنائم بدر وثبات الصف (41–59) • ٤: الإعداد والولاية بين المؤمنين (60–75) |
| 9 | التوبة (At-Tawbah) | 129 | 187–207 | 6 | 20 | ١: البراءة والعهود وعمارة المساجد (1–28) • ٢: حنين والنفير في سبيل الله (29–48) • ٣: كشف أحوال المنافقين والصدقات (49–72) • ٤: خطورة النفاق والغزوات (73–99) • ٥: السابقون الأولون وتوبة الثلاثة (100–118) • ٦: الصادقون وحرص النبي ﷺ (119–129) |
| 10 | يونس (Yunus) | 109 | 208–221 | 5 | 14 | ١: آيات الوحي والكون (1–25) • ٢: جزاء الحسنى ويوم الحشر (26–56) • ٣: القرآن شفاء وأولياء الله (57–70) • ٤: قصص نوح وموسى وقوم يونس (71–98) • ٥: سنة الهداية والثبات (99–109) |
| 11 | هود (Hud) | 123 | 221–235 | 5 | 15 | ١: إحكام القرآن وسنة الابتلاء (1–24) • ٢: سفينة نوح عليه السلام (25–49) • ٣: هود وصالح عليهما السلام (50–68) • ٤: إبراهيم ولوط وشعيب وموسى (69–99) • ٥: عاقبة القرى والاستقامة (100–123) |
| 12 | يوسف (Yusuf) | 111 | 235–248 | 5 | 14 | ١: الرؤيا والمحنة الأولى (1–21) • ٢: العفة والسجن وتأويل الرؤى (22–49) • ٣: ظهور البراءة والتمكين (50–68) • ٤: لقاء الإخوة والابتلاء بالصاع (69–87) • ٥: العفو واجتماع الشمل وعبرة القصص (88–111) |
| 13 | الرعد (Ar-Ra'd) | 43 | 249–255 | 3 | 7 | ١: آيات القدرة في الكون (1–18) • ٢: أولو الألباب وطمأنينة القلوب بذكر الله (19–31) • ٣: ثبات المرسلين وختام السورة (32–43) |
| 14 | إبراهيم (Ibrahim) | 52 | 255–261 | 3 | 7 | ١: إخراج الناس من الظلمات إلى النور (1–21) • ٢: مَثل الكلمة الطيبة ونعم الله (22–34) • ٣: دعوات إبراهيم الخليل ومشهد القيامة (35–52) |
| 15 | الحجر (Al-Hijr) | 99 | 262–267 | 3 | 6 | ١: حفظ الذكر وسنة الكون والخلق (1–44) • ٢: المتقون وضيف إبراهيم وأصحاب الحجر (45–84) • ٣: السبع المثاني واليقين (85–99) |
| 16 | النحل (An-Nahl) | 128 | 267–281 | 5 | 15 | ١: مواكب النعم ودلائل الألوهية (1–29) • ٢: جزاء المتقين ووظيفة الوحي (30–64) • ٣: عجائب النحل والأنعام والأمثال (65–89) • ٤: آية العدل والإحسان والوفاء بالعهد (90–110) • ٥: شكر النعم والدعوة بالحكمة (111–128) |
| 17 | الإسراء (Al-Isra) | 111 | 282–293 | 5 | 12 | ١: المسجد الأقصى وسنن الإفساد والقرآن يهدي (1–22) • ٢: وصايا التوحيد وبر الوالدين ومكارم الأخلاق (23–40) • ٣: تسبيح الكون وتكريم بني آدم (41–77) • ٤: الصلاة والقرآن وإعجازه (78–99) • ٥: موسى وفرعون وخشوع أولي العلم (100–111) |
| 18 | الكهف (Al-Kahf) | 110 | 293–304 | 5 | 14 | ١: الفتية أصحاب الكهف (1–26) • ٢: صاحب الجنتين ومثل الدنيا (27–49) • ٣: رحلة موسى والخضر (50–82) • ٤: ذو القرنين والتمكين العادل (83–98) • ٥: ميزان الأعمال وخواتيم الكهف (99–110) |
| 19 | مريم (Maryam) | 98 | 305–312 | 4 | 8 | ١: زكريا ويحيى وميلاد عيسى (1–40) • ٢: إبراهيم وموسى وإسماعيل وإدريس (41–65) • ٣: مشاهد البعث والحشر (66–87) • ٤: تنزيه الرحمن وودّ المؤمنين (88–98) |
| 20 | طه (Ta-Ha) | 135 | 312–321 | 4 | 10 | ١: القرآن رحمة ونداء موسى بالوادي المقدس (1–48) • ٢: مناظرة فرعون ويوم الزينة (49–79) • ٣: منّ الله على بني إسرائيل وفتنة السامري (80–114) • ٤: عهد آدم ومنهج الهدى والرضوان (115–135) |
| 21 | الأنبياء (Al-Anbiya) | 112 | 322–331 | 4 | 10 | ١: اقتراب الحساب ووحدانية الخالق (1–35) • ٢: نصرة الحق وحجة إبراهيم (36–73) • ٣: موكب الأنبياء واستجابة الدعوات (74–95) • ٤: أهوال الساعة والفزع الأكبر ورحمة العالمين (96–112) |
| 22 | الحج (Al-Hajj) | 78 | 332–341 | 4 | 10 | ١: زلزلة الساعة وأطوار الخلق (1–24) • ٢: أذان الحج وتعظيم شعائر الله (25–41) • ٣: الإذن بالدفاع وسنن النصرة (42–64) • ٤: دلائل القدرة ومقام الإخبات والجهاد (65–78) |
| 23 | المؤمنون (Al-Mu'minun) | 118 | 342–349 | 4 | 8 | ١: صفات المؤمنين وأطوار الخلق (1–22) • ٢: نوح وهود وموسى وعيسى وأمة الرسل الواحدة (23–56) • ٣: المسارعون في الخيرات ودلائل الربوبية (57–92) • ٤: الاستعاذة ومشهد الحساب وختام العزة (93–118) |
| 24 | النور (An-Nur) | 64 | 350–359 | 4 | 10 | ١: طهارة المجتمع وحديث الإفك (1–26) • ٢: آداب الاستئذان وغض البصر والعفاف (27–34) • ٣: آية النور وبيوت الطائعين وتسبيح الكون (35–46) • ٤: طاعة الرسول ووعد الاستخلاف وآداب البيوت (47–64) |
| 25 | الفرقان (Al-Furqan) | 77 | 359–366 | 3 | 8 | ١: تبارك الذي نزل الفرقان وتفنيد الشبهات (1–29) • ٢: تثبيت الفؤاد بالترتيل وآيات الكون (30–62) • ٣: صفات عباد الرحمن ودعاؤهم (63–77) |
| 26 | الشعراء (Ash-Shu'ara) | 227 | 367–376 | 5 | 10 | ١: موسى وفرعون ونجاة المؤمنين (1–68) • ٢: محاجة إبراهيم ودعاؤه (69–104) • ٣: نوح وهود وصالح (105–159) • ٤: لوط وشعيب (160–191) • ٥: تنزيل القرآن على قلب النبي ﷺ والشعراء المؤمنون (192–227) |
| 27 | النمل (An-Naml) | 93 | 377–385 | 4 | 9 | ١: موسى والقبس وسليمان والنملة والهدهد (1–44) • ٢: صالح ولوط في ميزان السنن (45–58) • ٣: آيات (أَمَّنْ خَلَقَ) وتفرد الله بالعلم والملك (59–79) • ٤: مشاهد الساعة والتوكل وتلاوة القرآن (80–93) |
| 28 | القصص (Al-Qasas) | 88 | 385–396 | 4 | 11 | ١: ميلاد موسى وحفظ الله له وأهل مدين (1–28) • ٢: البعثة ومواجهة فرعون وهلاكه (29–46) • ٣: هداية الوحي ومواقف القلوب (47–75) • ٤: فتنة قارون والعاقبة للمتقين (76–88) |
| 29 | العنكبوت (Al-'Ankabut) | 69 | 396–404 | 3 | 8 | ١: سنة الابتلاء وتمحيص الصادقين (1–27) • ٢: قصص الأمم ومثل بيت العنكبوت (28–45) • ٣: آيات القرآن وهداية المجاهدين (46–69) |
| 30 | الروم (Ar-Rum) | 60 | 404–410 | 3 | 7 | ١: وعد الله بنصر المؤمنين وآيات الخلق والمودة (1–27) • ٢: الفطرة السليمة والفساد في البر والبحر (28–45) • ٣: الرياح المبشرات والصبر لوعد الله الحق (46–60) |
| 31 | لقمان (Luqman) | 34 | 411–414 | 2 | 4 | ١: هدى المحسنين ووصايا لقمان الحكيم لابنه (1–19) • ٢: سعة كلمات الله ومفاتح الغيب الخمس (20–34) |
| 32 | السجدة (As-Sajdah) | 30 | 415–417 | 2 | 3 | ١: تدبير الأمر وخلق الإنسان وتجافي الجنوب عن المضاجع (1–17) • ٢: جزاء المؤمنين وآيات الإحياء في الأرض (18–30) |
| 33 | الأحزاب (Al-Ahzab) | 73 | 418–427 | 4 | 10 | ١: تقوى الله ومشهد غزوة الأحزاب والأسوة الحسنة (1–27) • ٢: أمهات المؤمنين والمسلمون والمسلمات (28–40) • ٣: الذكر الكثير ومقام النبي ﷺ وآداب البيوت (41–58) • ٤: الستر وحفظ الأمانة العظمى (59–73) |
| 34 | سبأ (Saba) | 54 | 428–434 | 3 | 6 | ١: إحاطة علم الله ونعم داود وسليمان وقصة سبأ (1–21) • ٢: بطلان الشرك والشفاعة بالحق والرزق (22–39) • ٣: قيام الناس مثنى وفرادى للحق (40–54) |
| 35 | فاطر (Fatir) | 45 | 434–440 | 3 | 6 | ١: فاطر السماوات والأرض ومفتاح الرحمة والعزة (1–18) • ٢: نور العلم وخشية العلماء وتجارة تلاوة الكتاب (19–35) • ٣: سنن الاستخلاف ولا يحيق المكر السيئ إلا بأهله (36–45) |
| 36 | يس (Ya-Sin) | 83 | 440–445 | 3 | 6 | ١: القرآن الحكيم وأصحاب القرية ومؤمن آل يس (1–32) • ٢: آيات الأرض والليل والشمس والفلك المشحون (33–54) • ٣: نعيم أهل الجنة وبراهين البعث وملكوت (كُن فَيَكُونُ) (55–83) |
| 37 | الصافات (As-Saffat) | 182 | 446–452 | 4 | 7 | ١: الملائكة الصافات ومشهد الفصل والجنة (1–74) • ٢: نوح وإبراهيم والذبيح العظيم (75–113) • ٣: موسى وهارون وإلياس ولوط ويونس (114–148) • ٤: تنزيه الله ونصرة المرسلين (149–182) |
| 38 | ص (Sad) | 88 | 453–458 | 3 | 6 | ١: الصبر على الأذى وأوابية داود عليه السلام (1–29) • ٢: سليمان وأيوب وموكب الأخيار (30–64) • ٣: النبأ العظيم وقصة خلق آدم وإبليس (65–88) |
| 39 | الزمر (Az-Zumar) | 75 | 458–467 | 4 | 9 | ١: إخلاص الدين لله وقنوت الليل وبشرى العباد (1–21) • ٢: شرح الصدر للإسلام وأحسن الحديث (22–41) • ٣: الشفاعة لله وآية الرجاء الكبرى والإنابة (42–63) • ٤: النفخ في الصور وسوق الزمر إلى الجنة (64–75) |
| 40 | غافر (Ghafir) | 85 | 467–476 | 4 | 9 | ١: غافر الذنب وحملة العرش ودعاؤهم للمؤمنين (1–22) • ٢: موسى ومؤمن آل فرعون (23–46) • ٣: تخاصم أهل النار والوعد بنصرة الرسل والدعاء (47–68) • ٤: آيات الآفاق والاعتبار بمصارع الأولين (69–85) |
| 41 | فصلت (Fussilat) | 54 | 477–482 | 3 | 6 | ١: تفصيل الكتاب وخلق السماوات والأرض (1–25) • ٢: الاستقامة وتنزل الملائكة ودفع السيئة بالحسنة (26–44) • ٣: آيات الله في الآفاق وفي الأنفس (45–54) |
| 42 | الشورى (Ash-Shura) | 53 | 483–489 | 3 | 6 | ١: وحدة رسالة الأنبياء وإقامة الدين (1–19) • ٢: حرث الآخرة وبسط الرزق وآيات البحر (20–35) • ٣: صفات أهل الإيمان والشورى ومراتب الوحي (36–53) |
| 43 | الزخرف (Az-Zukhruf) | 89 | 489–495 | 3 | 7 | ١: علو القرآن وبراءة إبراهيم من الشرك (1–35) • ٢: خطورة الإعراض عن ذكر الرحمن وموسى وعيسى (36–66) • ٣: الأخلاء يومئذ بعضهم لبعض عدو إلا المتقين (67–89) |
| 44 | الدخان (Ad-Dukhan) | 59 | 496–498 | 2 | 3 | ١: الليلة المباركة وموسى وفرعون (1–33) • ٢: يوم الفصل ومصير الفريقين وتيسير القرآن (34–59) |
| 45 | الجاثية (Al-Jathiyah) | 37 | 499–502 | 2 | 4 | ١: آيات السماوات والأرض والشريعة الهادية (1–21) • ٢: خطر الهوى ومشهد الجثو للحساب والكبرياء لله (22–37) |
| 46 | الأحقاف (Al-Ahqaf) | 35 | 502–506 | 2 | 4 | ١: الحق في الخلق وبر الوالدين واستقامة المؤمنين (1–20) • ٢: نذارة هود بالأحقاف واستماع الجن للقرآن وعزم الرسل (21–35) |
| 47 | محمد (Muhammad) | 38 | 507–510 | 2 | 4 | ١: نصرة الله لمن ينصره وأنهار الجنة (1–19) • ٢: التدبر في القرآن وفضح النفاق والبذل في سبيل الله (20–38) |
| 48 | الفتح (Al-Fath) | 29 | 511–515 | 2 | 4 | ١: الفتح المبين وإنزال السكينة وبيعة الرضوان (1–17) • ٢: ثمار الرضوان وتحقيق الرؤيا ووصف الصحابة الكرام (18–29) |
| 49 | الحجرات (Al-Hujurat) | 18 | 515–517 | 2 | 3 | ١: الأدب مع النبي ﷺ والتثبت من الأنباء والإصلاح (1–10) • ٢: تطهير اللسان والقلب وميزان التقوى وحقيقة الإيمان (11–18) |
| 50 | ق (Qaf) | 45 | 518–520 | 2 | 3 | ١: القرآن المجيد ودلائل البعث وإحاطة الرقباء (1–29) • ٢: الجنة لأهل الأوابية وتذكير من يخاف الوعيد (30–45) |
| 51 | الذاريات (Adh-Dhariyat) | 60 | 520–523 | 2 | 3 | ١: صدق الوعد وإحسان المتقين بالأسحار وضيف إبراهيم (1–37) • ٢: موسى وعاد وثمود والفرار إلى الله والغاية العظمى (38–60) |
| 52 | الطور (At-Tur) | 49 | 523–525 | 2 | 3 | ١: القسم بالطور وعذاب المكذبين ونعيم الأبرار وذرياتهم (1–28) • ٢: البراهين العقلية القاطعة والصبر لحكم الله والتسبيح (29–49) |
| 53 | النجم (An-Najm) | 62 | 526–528 | 2 | 3 | ١: صدق الوحي والمعراج وإبطال الأوثان والظن (1–32) • ٢: عدل الجزاء وسنن الإهلاك وآلاء الرب والسجود لله (33–62) |
| 54 | القمر (Al-Qamar) | 55 | 528–531 | 2 | 3 | ١: انشقاق القمر وقوم نوح وعاد وتيسير القرآن للذكر (1–32) • ٢: ثمود وقوم لوط وآل فرعون ومقعد صدق عند مليك مقتدر (33–55) |
| 55 | الرحمن (Ar-Rahman) | 78 | 531–534 | 3 | 4 | ١: تعليم القرآن وخلق الإنسان وميزان الكون وآلاؤه (1–25) • ٢: الفناء والبقاء ومشهد الحساب (26–45) • ٣: جنتا المقربين وجنتا أصحاب اليمين (46–78) |
| 56 | الواقعة (Al-Waqi'ah) | 96 | 534–537 | 3 | 4 | ١: وقوع الواقعة والسابقون وأصحاب اليمين (1–40) • ٢: أصحاب الشمال وبراهين الخلق والزرع والماء والنار (41–74) • ٣: القسم بمواقع النجوم والقرآن الكريم ومشهد الاحتضار (75–96) |
| 57 | الحديد (Al-Hadid) | 29 | 537–541 | 2 | 4 | ١: تسبيح الكون والإنفاق ونور المؤمنين يوم القيامة (1–15) • ٢: خشوع القلوب لذكر الله وحقيقة الدنيا والمسابقة للمغفرة (16–29) |
| 58 | المجادلة (Al-Mujadilah) | 22 | 542–545 | 2 | 3 | ١: سمع الله وحكم الظهار وإحاطة علمه بالنجوى (1–10) • ٢: آداب المجالس وحزب الله المفلحون (11–22) |
| 59 | الحشر (Al-Hashr) | 24 | 545–548 | 2 | 3 | ١: إجلاء بني النضير والفيء والمهاجرون والأنصار (1–10) • ٢: خذلان النفاق وتقوى الغد وخشية القرآن وأسماء الله الحسنى (11–24) |
| 60 | الممتحنة (Al-Mumtahanah) | 13 | 549–551 | 1 | 2 | ١: فقه الموالاة وأسوة إبراهيم والبر والقسط وبيعة المؤمنات (1–13) |
| 61 | الصف (As-Saff) | 14 | 551–552 | 1 | 2 | ١: موافقة القول للعمل ووحدة الصف والتجارة المنجية (1–14) |
| 62 | الجمعة (Al-Jumu'ah) | 11 | 553–554 | 1 | 2 | ١: بعثة النبي الأمي وحمل الكتاب والسعي لذكر الله (1–11) |
| 63 | المنافقون (Al-Munafiqun) | 11 | 554–555 | 1 | 2 | ١: سمات النفاق والعزة لله والتحذير من إلهاء الأموال والإنفاق (1–11) |
| 64 | التغابن (At-Taghabun) | 18 | 556–557 | 1 | 2 | ١: إحسان الخلق ويوم التغابن وتسليم القلب وتقوى الله ما استطعتم (1–18) |
| 65 | الطلاق (At-Talaq) | 12 | 558–559 | 1 | 2 | ١: أحكام الطلاق والعدة ومن يتق الله يجعل له مخرجاً (1–12) |
| 66 | التحريم (At-Tahrim) | 12 | 560–561 | 1 | 2 | ١: التوبة النصوح ووقاية الأهل وضرب المثل بامرأة فرعون ومريم (1–12) |
| 67 | الملك (Al-Mulk) | 30 | 562–564 | 2 | 4 | ١: تبارك الذي بيده الملك وإتقان خلق السماوات (1–15) • ٢: دلائل القدرة في الطير والرزق والتوكل على الرحمن (16–30) |
| 68 | القلم (Al-Qalam) | 52 | 564–566 | 2 | 4 | ١: الخلق العظيم وقصة أصحاب الجنة (1–33) • ٢: نعيم المتقين ويوم يكشف عن ساق والصبر لحكم الرب (34–52) |
| 69 | الحاقة (Al-Haqqah) | 52 | 566–568 | 2 | 3 | ١: الحاقة ومصارع المكذبين ومشهد قراءة الكتب (1–37) • ٢: تنزيل رب العالمين وتذكرة المتقين (38–52) |
| 70 | المعارج (Al-Ma'arij) | 44 | 568–570 | 2 | 3 | ١: سأل سائل بعذاب واقع وطبيعة الإنسان الهلوع (1–21) • ٢: صفات المصلين المحافظين ومكرمو الجنات (22–44) |
| 71 | نوح (Nuh) | 28 | 570–571 | 1 | 2 | ١: دعوة نوح ليله ونهاره وثمرات الاستغفار ودعاؤه الختامي (1–28) |
| 72 | الجن (Al-Jinn) | 28 | 572–573 | 1 | 3 | ١: استماع الجن للقرآن العجب وإخلاص المساجد لله وعالم الغيب (1–28) |
| 73 | المزمل (Al-Muzzammil) | 20 | 574–575 | 1 | 2 | ١: قيام الليل وترتيل القرآن والتخفيف الرباني (1–20) |
| 74 | المدثر (Al-Muddaththir) | 56 | 575–577 | 2 | 3 | ١: قم فأنذر وتطهير الباطن والظاهر وعاقبة المعاند (1–31) • ٢: نذير للبشر وأسباب سقر وتذكرة الأبرار (32–56) |
| 75 | القيامة (Al-Qiyamah) | 40 | 577–578 | 1 | 2 | ١: يوم القيامة وحفظ الوحي ونضرة الوجوه وإحياء الموتى (1–40) |
| 76 | الإنسان (Al-Insan) | 31 | 578–580 | 2 | 3 | ١: خلق الإنسان ووفاء الأبرار وإطعام الطعام لوجه الله (1–22) • ٢: تنزيل القرآن والصبر لحكم الرب والذكر بكرة وأصيلاً (23–31) |
| 77 | المرسلات (Al-Mursalat) | 50 | 580–581 | 2 | 2 | ١: المرسلات عرفاً ويوم الفصل وويل للمكذبين (1–28) • ٢: مشاهد الجزاء وظلال المتقين وعيونهم (29–50) |
| 78 | النبأ (An-Naba) | 40 | 582–583 | 2 | 2 | ١: النبأ العظيم وآيات المهاد ويوم الفصل (1–20) • ٢: جزاء الطاغين ومفاز المتقين واليوم الحق (21–40) |
| 79 | النازعات (An-Nazi'at) | 46 | 583–584 | 2 | 2 | ١: النازعات والراجفة وحديث موسى وفرعون (1–26) • ٢: بناء السماء والطامة الكبرى ومقام خوف الرب (27–46) |
| 80 | عبس ('Abasa) | 42 | 585–586 | 2 | 2 | ١: عتاب الوحي وتذكرة الصحف المكرمة (1–23) • ٢: فلينظر الإنسان إلى طعامه ومشهد الصاخة (24–42) |
| 81 | التكوير (At-Takwir) | 29 | 586 | 1 | 2 | ١: تكوير الشمس وأمانة جبريل والقرآن ذكر للعالمين (1–29) |
| 82 | الانفطار (Al-Infitar) | 19 | 587 | 1 | 1 | ١: انفطار السماء وإحسان الخلق والكرام الكاتبون ويوم الدين (1–19) |
| 83 | المطففين (Al-Mutaffifin) | 36 | 587–589 | 2 | 2 | ١: خطر التطفيف وسجين ويوم يقوم الناس لرب العالمين (1–17) • ٢: كتاب الأبرار في عليين والرحيق المختوم (18–36) |
| 84 | الانشقاق (Al-Inshiqaq) | 25 | 589–590 | 1 | 1 | ١: انشقاق السماء وكدح الإنسان إلى ربه وأخذ الكتاب (1–25) |
| 85 | البروج (Al-Buruj) | 22 | 590 | 1 | 1 | ١: ثبات أصحاب الأخدود وعظيم اللوح المحفوظ (1–22) |
| 86 | الطارق (At-Tariq) | 17 | 591 | 1 | 1 | ١: النجم الثاقب ومبدأ الإنسان والقرآن قول فصل (1–17) |
| 87 | الأعلى (Al-A'la) | 19 | 591–592 | 1 | 1 | ١: تسبيح الرب الأعلى وتيسير اليسرى وفلاح من تزكى (1–19) |
| 88 | الغاشية (Al-Ghashiyah) | 26 | 592–593 | 1 | 1 | ١: وجوه الغاشية والتفكر في الإبل والسماء والجبال والأرض (1–26) |
| 89 | الفجر (Al-Fajr) | 30 | 593–594 | 1 | 2 | ١: الفجر وليال عشر وسنن الابتلاء ونداء النفس المطمئنة (1–30) |
| 90 | البلد (Al-Balad) | 20 | 594–595 | 1 | 1 | ١: كبد الإنسان واقتحام العقبة وأصحاب الميمنة (1–20) |
| 91 | الشمس (Ash-Shams) | 15 | 595 | 1 | 1 | ١: آيات الكون وتزكية النفس وعاقبة ثمود (1–15) |
| 92 | الليل (Al-Layl) | 21 | 595–596 | 1 | 1 | ١: شتى السعي وتيسير اليسرى وابتغاء وجه الأعلى (1–21) |
| 93 | الضحى (Ad-Duha) | 11 | 596 | 1 | 1 | ١: رعاية الله لنبيه ﷺ والتحديث بنعمة الرب (1–11) |
| 94 | الشرح (Ash-Sharh) | 8 | 596 | 1 | 1 | ١: شرح الصدر وإن مع العسر يسراً والنصب إلى الرب (1–8) |
| 95 | التين (At-Tin) | 8 | 597 | 1 | 1 | ١: خلق الإنسان في أحسن تقويم وأحكم الحاكمين (1–8) |
| 96 | العلق (Al-'Alaq) | 19 | 597–598 | 1 | 1 | ١: اقرأ باسم ربك الذي خلق واسجد واقترب (1–19) |
| 97 | القدر (Al-Qadr) | 5 | 598 | 1 | 1 | ١: ليلة القدر خير من ألف شهر وسلام الفجر (1–5) |
| 98 | البينة (Al-Bayyinah) | 8 | 598–599 | 1 | 1 | ١: البينة وإخلاص الدين لله وخير البرية (1–8) |
| 99 | الزلزلة (Az-Zalzalah) | 8 | 599 | 1 | 1 | ١: زلزال الأرض ومثقال الذرة من الخير والشر (1–8) |
| 100 | العاديات (Al-'Adiyat) | 11 | 599–600 | 1 | 1 | ١: العاديات ضبحاً وبعثرة القبور وتحصيل الصدور (1–11) |
| 101 | القارعة (Al-Qari'ah) | 11 | 600 | 1 | 1 | ١: القارعة وموازين الأعمال يوم القيامة (1–11) |
| 102 | التكاثر (At-Takathur) | 8 | 600 | 1 | 1 | ١: خطورة التكاثر والسؤال عن النعيم (1–8) |
| 103 | العصر (Al-'Asr) | 3 | 601 | 1 | 1 | ١: أركان النجاة الأربعة: الإيمان والعمل والحق والصبر (1–3) |
| 104 | الهمزة (Al-Humazah) | 9 | 601 | 1 | 1 | ١: حفظ اللسان من الهمز واللمز وفتنة جمع المال (1–9) |
| 105 | الفيل (Al-Fil) | 5 | 601 | 1 | 1 | ١: حفظ الله لبيته الحرام من أصحاب الفيل (1–5) |
| 106 | قريش (Quraysh) | 4 | 602 | 1 | 1 | ١: عبادة رب البيت شكراً لنعمتي الإطعام والأمان (1–4) |
| 107 | الماعون (Al-Ma'un) | 7 | 602 | 1 | 1 | ١: إكرام اليتيم والمسكين والخشوع في الصلاة (1–7) |
| 108 | الكوثر (Al-Kawthar) | 3 | 602 | 1 | 1 | ١: عطاء الكوثر والصلاة لربك والنحر (1–3) |
| 109 | الكافرون (Al-Kafirun) | 6 | 603 | 1 | 1 | ١: البراءة والتوحيد الخالص (1–6) |
| 110 | النصر (An-Nasr) | 3 | 603 | 1 | 1 | ١: نصر الله والفتح والتسبيح والاستغفار (1–3) |
| 111 | المسد (Al-Masad) | 5 | 603 | 1 | 1 | ١: خيبة عداوة الحق وعاقبة أبي لهب (1–5) |
| 112 | الإخلاص (Al-Ikhlas) | 4 | 604 | 1 | 1 | ١: التوحيد الخالص والصمدية المطلقة (1–4) |
| 113 | الفلق (Al-Falaq) | 5 | 604 | 1 | 1 | ١: الاستعاذة برب الفلق من شرور الخلق (1–5) |
| 114 | الناس (An-Nas) | 6 | 604 | 1 | 1 | ١: الاستعاذة برب الناس وملكهم وإلههم من الوسواس (1–6) |

---

## 6. Smart Notification System ("منظومة الإشعارات الداعمة لرحلة الحفظ")

Built directly onto Hojaty's native notification stack ([LocalNotificationService](file:///Users/a1/Projects/ana_osaly/lib/core/utils/local_notification_service.dart), [HojatyAlarmScheduler.kt](file:///Users/a1/Projects/ana_osaly/android/app/src/main/kotlin/com/wolfdev/hojaty/HojatyAlarmScheduler.kt), [HojatyBootReceiver.kt](file:///Users/a1/Projects/ana_osaly/android/app/src/main/kotlin/com/wolfdev/hojaty/HojatyBootReceiver.kt), and [HojatyNotificationManager.swift](file:///Users/a1/Projects/ana_osaly/ios/Runner/HojatyNotificationManager.swift)) under a dedicated channel `hojaty_hifz_channel_v1` (`رحلة حفظ القرآن`) using reserved alarm IDs `400..419`.

```mermaid
sequenceDiagram
    participant U as User / HifzCubit
    participant NS as LocalNotificationService
    participant Native as HojatyAlarmScheduler / iOS UNCenter
    participant App as Hojaty Deep-Link Router

    U->>NS: Enable Daily Reminder (Fixed 8:00 PM OR "20m after Fajr")
    U->>NS: Sync Active Journey (Surah, Station, Next Day, Due Reviews)
    NS->>Native: Schedule Daily Wird (ID 401) + Review Alert (ID 402) + Streak Guard (ID 403)
    Note over U,Native: If user completes Today's Day early -> Cancel ID 403 for today & advance ID 401 copy to Tomorrow's Day!
    Native-->>U: Fires Rich Localized Notification with Action "ابدأ الورد"
    U->>App: Taps Notification -> Opens HifzSurahRoadScreen / Active Station directly
```

### 6.1 Four Intelligent Notification Pillars
1. **Daily Memorization Wird (`تذكير الورد اليومي` — ID `401`):**
   - **Two Scheduling Modes (Hojaty Exclusive UX):**
     - **Fixed Time:** Any clock time chosen by the user (default `8:00 PM` matching the reference video).
     - **Prayer-Linked Time (`مرتبط بالصلاة`):** e.g., *15 minutes after Fajr* (the golden Prophetic time for Hifz!) or *after Maghrib / Isha*, dynamically computed from Hojaty's existing `PrayersHelper`!
   - **Dynamic Personalized Copy:** Instead of generic text, displays the exact active step:
     - *Arabic:* `حان وقت وردك في سورة البقرة 📖 — المحطة ١ (طريق الهداية) • اليوم ٢: الآيات ٨–١٤`
     - *English:* `Time for your Surah Al-Baqarah Wird 📖 — Station 1 • Day 2 (Ayahs 8–14)`
2. **Spaced Review Reminder (`تذكير مراجعة التثبيت` — ID `402`):**
   - **Zero Spam Rule:** Scheduled *only* for dates where `completed_days` actually has `next_review_at <= targetDay`. Never fires when `مراجعة اليوم` is empty!
   - Copy: `مراجعة اليوم جاهزة 🎯 — لديك ورد مستحق لتثبيت حفظك ورفع نسبة الثبات.`
3. **Gentle Evening Streak Saver (`حافظ على سلسلتك` — ID `403`, Optional Toggle):**
   - Scheduled for `9:30 PM` *only* if today's Day is not yet completed. Automatically cancelled the moment the user checks off today's Day!
4. **Boot Persistence & One-Tap Deep-Linking:**
   - Android `HojatyBootReceiver.kt` re-arms Hifz daily alarms from `SharedPreferences` on device reboot.
   - Tapping any Hifz notification passes `route = hifz_surah_road` + `surahId` to open directly into the user's Surah Road!

---

## 7. Clean Codebase Architecture & Strict Guideline Compliance

### 7.1 Target File Structure (`lib/features/hifz/`) — Deletion Over Bloat

```text
lib/features/hifz/
├── di/
│   └── hifz_injector.dart
├── data/
│   ├── datasources/
│   │   ├── hifz_local_dao.dart              # Upgraded v2 SQLite (journeys, completed_days, recordings, cache)
│   │   ├── hifz_surah_roads_loader.dart     # Loads & caches assets/data/hifz_surah_roads.json (all 114 surahs)
│   │   ├── hifz_quran_text_resolver.dart    # Resolves HafsSmart text, Emaly text, Tafsir & Mushaf bounds
│   │   └── audio_cache_manager.dart         # Kept: atomic EveryAyah + CDN fallback caching
│   ├── models/
│   │   ├── surah_road_model.dart            # SurahRoadModel, StationRoadModel, DaySliceModel
│   │   └── reciter_registry.dart            # Updated: adds Maher Al-Muaiqly + Al-Husary + Al-Minshawi + Al-Afasy
│   └── repositories/
│       └── hifz_repository_impl.dart
├── domain/
│   ├── entities/                            # SurahRoad, StationRoad, DaySlice, SurahJourneyProgress, DayRecording
│   ├── repositories/
│   │   └── hifz_repository.dart
│   ├── usecases/
│   │   └── calculate_spaced_review.dart     # Adapted for Day-level Leitner boxes (1..5) & Retention %
│   └── utils/
│       └── global_ayah_mapper.dart          # Kept: O(1) ayah mapping
├── engine/
│   ├── hifz_audio_handler.dart              # Kept: background ayah/day player + full-surah bridge
│   ├── hifz_recorder_service.dart           # Thin wrapper over HifzPlatformChannel native mic recorder
│   ├── hifz_notification_scheduler.dart     # Coordinates Hifz alarms via LocalNotificationService
│   └── hifz_platform_channel.dart           # Wakelock + backup exclusion + native M4A record/stop/amplitude
└── presentation/
    ├── cubits/
    │   ├── hifz_hub_cubit.dart & hifz_hub_state.dart           # Unified immutable state + HifzStatus enum
    │   ├── hifz_surah_road_cubit.dart & hifz_surah_road_state.dart
    │   └── hifz_station_cubit.dart & hifz_station_state.dart   # Day playback, loop, self-test mask, recordings
    ├── screens/
    │   ├── hifz_hub_screen.dart             # All-114 Surahs list + Active Journey resume
    │   ├── hifz_surah_road_screen.dart      # Surah Roadmap Dashboard (Hero ring, 3 stats, Review, Stations)
    │   ├── hifz_station_screen.dart         # 3-Tab Station screen (الآيات | المصحف | الأيام)
    │   └── audio_storage_sheet.dart         # Kept: offline cache manager
    └── widgets/                             # Strict 1-class-per-file, ZERO Widget helper methods
        ├── hub/                             # HifzActiveJourneyBanner, HifzSurahFilterBar, HifzSurahDirectoryTile
        ├── road/                            # HifzRoadHeroCard, HifzRoadStatsStrip, HifzRoadActionsSection, HifzTodayReviewCard, HifzStationRoadCard
        ├── station/                         # HifzStationTabSelector, HifzDaySectionHeader, HifzDayAyahCard, HifzScopedMushafView, HifzDayChecklistTile
        ├── sheets/                          # HifzAyahTafsirSheet, HifzRecordingsSheet, HifzSettingsSheet
        └── hifz_mini_player.dart            # Kept & streamlined
```

**Obsolete Complex Files to Delete:** `smart_loop_dock.dart`, `hifz_live_phase_bar.dart`, `hifz_quick_loop_banner.dart`, `hifz_curated_tracks_carousel.dart`, `hifz_curated_track_card.dart`, `hifz_empty_plan_card.dart`, `hifz_hero_plan_card.dart`, `hifz_review_radar_card.dart`, `track_setup_sheet.dart`, `hifz_studio_screen.dart`, `focus_card_view.dart`, `focus_ayah_card.dart`, `assets/data/hifz_tracks.json`.

### 7.2 Mandatory Architectural Guardrails (`<user_rules>`)
- **Unified BLoC/Cubit State:** Every Cubit uses a single immutable state class + status enum (`initial, loading, success, failure`), `final` fields, `.copyWith()`, and nullable `errorMessage` (set only on `.failure`, cleared on `.loading`).
- **Strict UI Rules:** One widget class per file in `widgets/`; **zero `Widget _build*()` helper methods**; `const` constructors everywhere possible; `if (!mounted) return;` after every `await`.
- **Zero Raw Strings / Colors:** All labels added to `lib/l10n/app_ar.arb` & `lib/l10n/app_en.arb`; all colors from `AppColors` / `ThemeData`; all text styles through `context.textTheme` / `AppFonts`.
- **Self-Check Verification:** One standalone pure-Dart assertion script verifying 100% of the 114 Surahs in `hifz_surah_roads.json` (ayah continuity, station boundaries, and Leitner retention math).

---

## 8. Execution Phases (Upon Your Approval)

1. **Phase 1 — 114-Surah Road JSON & Data Layer:** Generate and validate `assets/data/hifz_surah_roads.json` for all 114 Surahs, upgrade `HifzLocalDao` (`v2` migration), update `HifzQuranTextResolver` (adding `tafseer` & `emalyText`, fixing the end-symbol bug), and add Maher Al-Muaiqly to `ReciterRegistry`.
2. **Phase 2 — Native Recorder & Smart Notifications:** Add lightweight M4A recording (`MediaRecorder` / `AVAudioRecorder`) to `HifzPlatformChannel` + `RECORD_AUDIO` / `NSMicrophoneUsageDescription` checks, and add Hifz alarm scheduling (`IDs 401–403` + boot re-arm + deep-link) to `LocalNotificationService`, `HojatyAlarmScheduler.kt`, and `HojatyNotificationManager.swift`.
3. **Phase 3 — Unified Cubits & Localization:** Add Arabic & English localization keys to `app_ar.arb` / `app_en.arb` and implement `HifzHubCubit`, `HifzSurahRoadCubit`, and `HifzStationCubit`.
4. **Phase 4 — Clean UI Screens & Extracted Widgets:** Build `HifzHubScreen` (114 Surahs), `HifzSurahRoadScreen` (Surah Dashboard), `HifzStationScreen` (`الآيات` | `المصحف` | `الأيام`), `HifzAyahTafsirSheet`, `HifzRecordingsSheet` (with Compare-with-Sheikh), and `HifzSettingsSheet`, then delete all deprecated Studio files.
5. **Phase 5 — Router Wiring & Data Integrity Self-Check:** Wire `AppRouter` deep-links and run pure-Dart data/logic assertions on the 114-Surah JSON & retention calculations.

---

## 9. Quick Decisions Before Coding

1. **Default Entry Behavior on the "حِفظي" Tab:**
   - **Option A (Recommended):** Show the **114-Surah Directory (`HifzHubScreen`)** with a prominent **"Active Surah Card"** pinned at the top so 1 tap opens your current Surah's Road, while browsing any other Surah is always right below.
   - **Option B:** Open directly into the **Active Surah's Road (`HifzSurahRoadScreen`)** (just like the Al-Baqarah video), with a **"كل السور (١١٤)"** switcher button in the top bar.
2. **Pace Flexibility:** Keep each Surah's curated Road fixed for maximum simplicity (like the video), or include an optional **"تغيير السرعة" (Relaxed / Balanced / Intensive)** toggle in Settings?
