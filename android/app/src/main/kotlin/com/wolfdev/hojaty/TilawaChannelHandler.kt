package com.wolfdev.hojaty

import android.Manifest
import android.app.Activity
import android.content.pm.PackageManager
import android.os.Handler
import android.os.Looper
import androidx.core.app.ActivityCompat
import androidx.core.content.ContextCompat
import dev.tilawa.Microphone
import dev.tilawa.Passage
import dev.tilawa.SessionPolicy
import dev.tilawa.Tilawa
import dev.tilawa.TilawaException
import dev.tilawa.TilawaOptions
import dev.tilawa.TilawaSession
import io.flutter.embedding.engine.FlutterEngine
import io.flutter.plugin.common.EventChannel
import io.flutter.plugin.common.MethodCall
import io.flutter.plugin.common.MethodChannel
import java.io.File
import kotlinx.coroutines.CoroutineScope
import kotlinx.coroutines.Dispatchers
import kotlinx.coroutines.Job
import kotlinx.coroutines.SupervisorJob
import kotlinx.coroutines.cancel
import kotlinx.coroutines.flow.catch
import kotlinx.coroutines.launch

/**
 * Native bridge wrapping `dev.tilawa:tilawa-android` behind dedicated Flutter channels.
 */
class TilawaChannelHandler(
    private val activity: Activity,
) : MethodChannel.MethodCallHandler {

    companion object {
        private const val METHODS_CHANNEL = "com.wolfdev.hojaty/tilawa_methods"
        private const val EVENTS_CHANNEL = "com.wolfdev.hojaty/tilawa_events"
        private const val PROGRESS_CHANNEL = "com.wolfdev.hojaty/tilawa_progress"
        const val MIC_PERMISSION_REQUEST_CODE = 103
    }

    private val mainHandler = Handler(Looper.getMainLooper())
    private val scope = CoroutineScope(SupervisorJob() + Dispatchers.Default)

    private var methodChannel: MethodChannel? = null
    private var eventsChannel: EventChannel? = null
    private var progressChannel: EventChannel? = null

    private var eventSink: EventChannel.EventSink? = null
    private var progressSink: EventChannel.EventSink? = null

    private var tilawa: Tilawa? = null
    private var activeSession: TilawaSession? = null
    private var activeMicrophone: Microphone? = null
    private var eventsJob: Job? = null

    private var pendingStartCall: MethodCall? = null
    private var pendingStartResult: MethodChannel.Result? = null

    private val cacheDir: File
        get() = File(activity.applicationContext.noBackupFilesDir, "tilawa")

    fun attach(flutterEngine: FlutterEngine) {
        val messenger = flutterEngine.dartExecutor.binaryMessenger
        methodChannel = MethodChannel(messenger, METHODS_CHANNEL).apply {
            setMethodCallHandler(this@TilawaChannelHandler)
        }
        eventsChannel = EventChannel(messenger, EVENTS_CHANNEL).apply {
            setStreamHandler(object : EventChannel.StreamHandler {
                override fun onListen(arguments: Any?, events: EventChannel.EventSink?) {
                    eventSink = events
                }

                override fun onCancel(arguments: Any?) {
                    eventSink = null
                }
            })
        }
        progressChannel = EventChannel(messenger, PROGRESS_CHANNEL).apply {
            setStreamHandler(object : EventChannel.StreamHandler {
                override fun onListen(arguments: Any?, events: EventChannel.EventSink?) {
                    progressSink = events
                }

                override fun onCancel(arguments: Any?) {
                    progressSink = null
                }
            })
        }
    }

    override fun onMethodCall(call: MethodCall, result: MethodChannel.Result) {
        when (call.method) {
            "checkModelStatus" -> handleCheckModelStatus(result)
            "initialize" -> handleInitialize(call, result)
            "startMemorization" -> handleStartMemorization(call, result)
            "stopSession" -> handleStopSession(result)
            "clearModelCache" -> handleClearModelCache(result)
            "dispose" -> {
                disposeInternal()
                result.success(true)
            }
            else -> result.notImplemented()
        }
    }

    fun onRequestPermissionsResult(requestCode: Int, grantResults: IntArray): Boolean {
        if (requestCode != MIC_PERMISSION_REQUEST_CODE) return false
        val call = pendingStartCall
        val result = pendingStartResult
        pendingStartCall = null
        pendingStartResult = null
        if (call == null || result == null) return true

        val granted = grantResults.isNotEmpty() && grantResults[0] == PackageManager.PERMISSION_GRANTED
        if (!granted) {
            result.error("MicrophoneError", "Microphone permission was denied", "denied")
            return true
        }
        startSessionNow(call, result)
        return true
    }

    private fun handleCheckModelStatus(result: MethodChannel.Result) {
        scope.launch(Dispatchers.IO) {
            val dir = cacheDir
            var totalBytes = 0L
            var hasModel = false
            var hasReference = false
            if (dir.exists()) {
                dir.walkTopDown().filter { it.isFile }.forEach { file ->
                    totalBytes += file.length()
                    val name = file.name.lowercase()
                    if (name.endsWith(".onnx")) hasModel = true
                    if (name.contains("ref") && name.endsWith(".json")) hasReference = true
                }
            }
            val payload = mapOf(
                "isAvailable" to true,
                "isDownloaded" to (hasModel && hasReference),
                "cachedBytes" to totalBytes,
                "isInitialized" to (tilawa != null),
            )
            postMain { result.success(payload) }
        }
    }

    private fun handleInitialize(call: MethodCall, result: MethodChannel.Result) {
        if (tilawa != null) {
            postMain {
                progressSink?.success(
                    mapOf(
                        "stage" to "warmup",
                        "loaded" to 1L,
                        "total" to 1L,
                        "fraction" to 1.0,
                        "isReady" to true,
                    ),
                )
                result.success(true)
            }
            return
        }

        val enablePronunciation = call.argument<Boolean>("enablePronunciation") ?: true
        val extra = if (enablePronunciation) {
            emptyMap<String, Any?>()
        } else {
            mapOf("wordVerifier" to false)
        }

        scope.launch {
            try {
                val options = TilawaOptions(
                    tier = "auto",
                    telemetry = false,
                    extra = extra,
                    onProgress = { progress ->
                        val fraction = if (progress.total > 0L) {
                            (progress.loaded.toDouble() / progress.total.toDouble()).coerceIn(0.0, 1.0)
                        } else {
                            0.0
                        }
                        postMain {
                            progressSink?.success(
                                mapOf(
                                    "key" to progress.key,
                                    "loaded" to progress.loaded,
                                    "total" to progress.total,
                                    "fraction" to fraction,
                                    "isReady" to false,
                                ),
                            )
                        }
                    },
                )
                val engine = Tilawa.create(activity.applicationContext, options)
                tilawa = engine
                postMain {
                    progressSink?.success(
                        mapOf(
                            "stage" to "warmup",
                            "loaded" to 1L,
                            "total" to 1L,
                            "fraction" to 1.0,
                            "isReady" to true,
                        ),
                    )
                    result.success(true)
                }
            } catch (e: TilawaException) {
                postMain { result.error(e.name, e.message ?: e.name, e.detail) }
            } catch (e: Throwable) {
                postMain { result.error("TilawaLoadError", e.message ?: "Failed to initialize Tilawa", "model") }
            }
        }
    }

    private fun handleStartMemorization(call: MethodCall, result: MethodChannel.Result) {
        val granted = ContextCompat.checkSelfPermission(
            activity,
            Manifest.permission.RECORD_AUDIO,
        ) == PackageManager.PERMISSION_GRANTED
        if (!granted) {
            pendingStartCall = call
            pendingStartResult = result
            ActivityCompat.requestPermissions(
                activity,
                arrayOf(Manifest.permission.RECORD_AUDIO),
                MIC_PERMISSION_REQUEST_CODE,
            )
            return
        }
        startSessionNow(call, result)
    }

    private fun startSessionNow(call: MethodCall, result: MethodChannel.Result) {
        val engine = tilawa
        if (engine == null) {
            result.error("TilawaLoadError", "Tilawa engine is not initialized", "model")
            return
        }

        val surah = call.argument<Int>("surah") ?: 1
        val fromAyah = call.argument<Int>("fromAyah") ?: 1
        val toAyah = call.argument<Int>("toAyah") ?: fromAyah
        val confirmMode = call.argument<String>("confirm") ?: "next-word"
        val confirmDelayMs = (call.argument<Number>("confirmDelayMs"))?.toLong() ?: 2500L
        val minConfidence = call.argument<Double>("minConfidence") ?: 0.6
        val countSelfCorrections = call.argument<Boolean>("countSelfCorrections") ?: false
        val pronunciation = call.argument<Boolean>("pronunciation") ?: false

        val confirm = if (confirmMode == "delay") {
            SessionPolicy.Confirm.AfterDelay(confirmDelayMs)
        } else {
            SessionPolicy.Confirm.AfterNextWord
        }
        val policy = SessionPolicy(
            confirm = confirm,
            minConfidence = minConfidence,
            countSelfCorrections = countSelfCorrections,
            pronunciation = if (pronunciation) SessionPolicy.Pronunciation.All else null,
        )

        scope.launch {
            try {
                stopActiveSessionInternal()
                val session = engine.startMemorization(
                    passage = Passage(surah = surah, fromAyah = fromAyah, toAyah = toAyah),
                    policy = policy,
                )
                activeSession = session
                eventsJob = scope.launch {
                    session.events
                        .catch { error ->
                            val (name, msg, detail) = if (error is TilawaException) {
                                Triple(error.name, error.message ?: error.name, error.detail)
                            } else {
                                Triple("TilawaError", error.message ?: "Recitation stream failed", null)
                            }
                            postMain { eventSink?.error(name, msg, detail) }
                        }
                        .collect { event ->
                            postMain { eventSink?.success(event.json) }
                        }
                }
                activeMicrophone = session.listen()
                postMain { result.success(true) }
            } catch (e: TilawaException) {
                stopActiveSessionInternal()
                postMain { result.error(e.name, e.message ?: e.name, e.detail) }
            } catch (e: Throwable) {
                stopActiveSessionInternal()
                postMain { result.error("TilawaError", e.message ?: "Failed to start memorization", null) }
            }
        }
    }

    private fun handleStopSession(result: MethodChannel.Result) {
        scope.launch {
            stopActiveSessionInternal()
            postMain { result.success(true) }
        }
    }

    private fun handleClearModelCache(result: MethodChannel.Result) {
        scope.launch(Dispatchers.IO) {
            try {
                stopActiveSessionInternal()
                tilawa?.let {
                    try {
                        it.dispose()
                    } catch (_: Throwable) {
                    }
                }
                tilawa = null
                val dir = cacheDir
                if (dir.exists()) {
                    dir.deleteRecursively()
                }
                postMain { result.success(true) }
            } catch (e: Throwable) {
                postMain { result.error("CacheError", e.message ?: "Failed to clear Tilawa cache", null) }
            }
        }
    }

    private suspend fun stopActiveSessionInternal() {
        val mic = activeMicrophone
        val session = activeSession
        activeMicrophone = null
        activeSession = null
        try {
            mic?.stop()
        } catch (_: Throwable) {
        }
        try {
            session?.dispose()
        } catch (_: Throwable) {
        }
        eventsJob?.cancel()
        eventsJob = null
    }

    fun dispose() {
        methodChannel?.setMethodCallHandler(null)
        methodChannel = null
        eventsChannel?.setStreamHandler(null)
        eventsChannel = null
        progressChannel?.setStreamHandler(null)
        progressChannel = null
        eventSink = null
        progressSink = null
        disposeInternal(cancelScopeAfter = true)
    }

    private fun disposeInternal(cancelScopeAfter: Boolean = false) {
        pendingStartCall = null
        pendingStartResult = null
        val mic = activeMicrophone
        val session = activeSession
        val engine = tilawa
        activeMicrophone = null
        activeSession = null
        tilawa = null
        eventsJob?.cancel()
        eventsJob = null
        scope.launch {
            try {
                mic?.stop()
            } catch (_: Throwable) {
            }
            try {
                session?.dispose()
            } catch (_: Throwable) {
            }
            try {
                engine?.dispose()
            } catch (_: Throwable) {
            } finally {
                if (cancelScopeAfter) {
                    scope.cancel()
                }
            }
        }
    }

    private fun postMain(block: () -> Unit) {
        if (Looper.myLooper() == Looper.getMainLooper()) {
            block()
        } else {
            mainHandler.post(block)
        }
    }
}
