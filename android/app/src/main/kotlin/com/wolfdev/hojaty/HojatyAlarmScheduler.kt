package com.wolfdev.hojaty

import android.app.AlarmManager
import android.app.PendingIntent
import android.content.Context
import android.content.Intent
import android.content.SharedPreferences
import android.os.Build
import android.util.Log
import androidx.core.app.NotificationManagerCompat
import org.json.JSONArray
import kotlin.random.Random

object HojatyAlarmScheduler {
    private const val TAG = "HojatyAlarmScheduler"
    private const val PREFS_NAME = "hojaty_notifications_prefs"
    private const val KEY_SALAWAT_ENABLED = "salawat_enabled"
    private const val KEY_SALAWAT_INTERVAL_MINUTES = "salawat_interval_minutes"
    private const val KEY_AYAH_REMINDER_ENABLED = "ayah_reminder_enabled"
    private const val KEY_AYAH_REMINDER_INTERVAL_MINUTES = "ayah_reminder_interval_minutes"
    private const val KEY_AYAH_REMINDER_ITEMS = "ayah_reminder_items"
    private const val KEY_LAST_AYAH_ID = "ayah_reminder_last_id"

    const val SALAWAT_ALARM_ID = 777
    const val DEFAULT_SALAWAT_INTERVAL_MINUTES = 60

    const val AYAH_REMINDER_ALARM_ID = 778
    const val DEFAULT_AYAH_REMINDER_INTERVAL_MINUTES = 30

    private fun getPrefs(context: Context): SharedPreferences {
        return context.getSharedPreferences(PREFS_NAME, Context.MODE_PRIVATE)
    }

    private fun setAlarm(context: Context, id: Int, triggerTimeMillis: Long, intent: Intent) {
        val alarmManager = context.getSystemService(Context.ALARM_SERVICE) as? AlarmManager ?: return
        val pendingIntent = PendingIntent.getBroadcast(
            context,
            id,
            intent,
            PendingIntent.FLAG_UPDATE_CURRENT or PendingIntent.FLAG_IMMUTABLE
        )

        try {
            if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.M) {
                if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.S) {
                    if (alarmManager.canScheduleExactAlarms()) {
                        alarmManager.setExactAndAllowWhileIdle(AlarmManager.RTC_WAKEUP, triggerTimeMillis, pendingIntent)
                    } else {
                        alarmManager.setAndAllowWhileIdle(AlarmManager.RTC_WAKEUP, triggerTimeMillis, pendingIntent)
                    }
                } else {
                    alarmManager.setExactAndAllowWhileIdle(AlarmManager.RTC_WAKEUP, triggerTimeMillis, pendingIntent)
                }
            } else {
                alarmManager.setExact(AlarmManager.RTC_WAKEUP, triggerTimeMillis, pendingIntent)
            }
            Log.i(TAG, "Scheduled alarm ID $id at $triggerTimeMillis (in ${(triggerTimeMillis - System.currentTimeMillis()) / 1000}s)")
        } catch (e: Exception) {
            Log.e(TAG, "Error setting alarm ID $id: ${e.message}")
        }
    }

    fun cancelAlarm(context: Context, id: Int) {
        val alarmManager = context.getSystemService(Context.ALARM_SERVICE) as? AlarmManager ?: return
        val intent = Intent(context, HojatyAlarmReceiver::class.java)
        val pendingIntent = PendingIntent.getBroadcast(
            context,
            id,
            intent,
            PendingIntent.FLAG_UPDATE_CURRENT or PendingIntent.FLAG_IMMUTABLE
        )
        alarmManager.cancel(pendingIntent)
        pendingIntent.cancel()
        NotificationManagerCompat.from(context).cancel(id)
        Log.i(TAG, "Cancelled alarm and notification ID $id")
    }

    private fun isAlarmScheduled(context: Context, id: Int): Boolean {
        val intent = Intent(context, HojatyAlarmReceiver::class.java)
        val existing = PendingIntent.getBroadcast(
            context,
            id,
            intent,
            PendingIntent.FLAG_NO_CREATE or PendingIntent.FLAG_IMMUTABLE
        )
        return existing != null
    }

    // -------------------------------------------------------------------------
    // Prayers
    // -------------------------------------------------------------------------

    fun schedulePrayer(
        context: Context,
        id: Int,
        triggerTimeMillis: Long,
        title: String,
        body: String,
        soundId: String?,
        soundPath: String?
    ) {
        val intent = Intent(context, HojatyAlarmReceiver::class.java).apply {
            putExtra("id", id)
            putExtra("type", "prayer")
            putExtra("title", title)
            putExtra("body", body)
            putExtra("soundId", soundId)
            putExtra("soundPath", soundPath)
        }
        setAlarm(context, id, triggerTimeMillis, intent)
    }

    fun cancelAllPrayers(context: Context) {
        AzanNativePlayer.stop()
        AzanFlipDetector.stop()
        for (id in 100..105) {
            cancelAlarm(context, id)
        }
        cancelAlarm(context, 999)
        cancelAlarm(context, 996)
    }

    // -------------------------------------------------------------------------
    // Pre-Prayer Reminder
    // -------------------------------------------------------------------------

    fun schedulePrePrayer(
        context: Context,
        id: Int,
        triggerTimeMillis: Long,
        title: String,
        body: String
    ) {
        val intent = Intent(context, HojatyAlarmReceiver::class.java).apply {
            putExtra("id", id)
            putExtra("type", "pre_prayer")
            putExtra("title", title)
            putExtra("body", body)
        }
        setAlarm(context, id, triggerTimeMillis, intent)
    }

    fun cancelAllPrePrayers(context: Context) {
        for (id in 150..155) {
            cancelAlarm(context, id)
        }
        cancelAlarm(context, 998)
        cancelAlarm(context, 995)
    }

    // -------------------------------------------------------------------------
    // Salawat Periodic Reminder
    // -------------------------------------------------------------------------

    fun setSalawatEnabled(
        context: Context,
        enabled: Boolean,
        intervalMinutes: Int? = null
    ) {
        val editor = getPrefs(context).edit().putBoolean(KEY_SALAWAT_ENABLED, enabled)
        if (intervalMinutes != null) {
            editor.putInt(KEY_SALAWAT_INTERVAL_MINUTES, intervalMinutes.coerceIn(60, 360))
        }
        editor.apply()
        if (enabled) {
            scheduleNextHourlySalawat(context)
        } else {
            cancelAlarm(context, SALAWAT_ALARM_ID)
        }
    }

    fun getSalawatIntervalMinutes(context: Context): Int {
        return getPrefs(context)
            .getInt(KEY_SALAWAT_INTERVAL_MINUTES, DEFAULT_SALAWAT_INTERVAL_MINUTES)
            .coerceIn(60, 360)
    }

    fun isSalawatEnabled(context: Context): Boolean {
        return getPrefs(context).getBoolean(KEY_SALAWAT_ENABLED, true)
    }

    fun scheduleNextHourlySalawat(context: Context) {
        if (!isSalawatEnabled(context)) return

        val intervalMinutes = getSalawatIntervalMinutes(context)
        val triggerAtMillis = System.currentTimeMillis() + intervalMinutes * 60_000L
        val intent = Intent(context, HojatyAlarmReceiver::class.java).apply {
            putExtra("id", SALAWAT_ALARM_ID)
            putExtra("type", "salawat")
            putExtra("title", "الصلاة على النبي ﷺ")
            putExtra("body", "اللهم صلِّ وسلِّم وبارك على سيدنا محمد وعلى آله وصحبه أجمعين")
        }
        setAlarm(context, SALAWAT_ALARM_ID, triggerAtMillis, intent)
        Log.i(TAG, "Scheduled next Salawat alarm in ${intervalMinutes}m at $triggerAtMillis")
    }

    // -------------------------------------------------------------------------
    // Periodic Ayah Reminder
    // -------------------------------------------------------------------------

    fun setAyahReminderEnabled(
        context: Context,
        enabled: Boolean,
        ayahsJson: String? = null,
        forceReschedule: Boolean = false,
        intervalMinutes: Int? = null
    ) {
        val editor = getPrefs(context).edit().putBoolean(KEY_AYAH_REMINDER_ENABLED, enabled)
        if (!ayahsJson.isNullOrBlank()) {
            editor.putString(KEY_AYAH_REMINDER_ITEMS, ayahsJson)
        }
        if (intervalMinutes != null) {
            editor.putInt(KEY_AYAH_REMINDER_INTERVAL_MINUTES, intervalMinutes.coerceIn(30, 360))
        }
        editor.apply()

        if (enabled) {
            if (forceReschedule || !isAlarmScheduled(context, AYAH_REMINDER_ALARM_ID)) {
                scheduleNextAyahReminder(context)
            }
        } else {
            cancelAlarm(context, AYAH_REMINDER_ALARM_ID)
        }
    }

    fun getAyahReminderIntervalMinutes(context: Context): Int {
        return getPrefs(context)
            .getInt(KEY_AYAH_REMINDER_INTERVAL_MINUTES, DEFAULT_AYAH_REMINDER_INTERVAL_MINUTES)
            .coerceIn(30, 360)
    }

    fun isAyahReminderEnabled(context: Context): Boolean {
        return getPrefs(context).getBoolean(KEY_AYAH_REMINDER_ENABLED, true)
    }

    fun scheduleNextAyahReminder(context: Context) {
        if (!isAyahReminderEnabled(context)) return

        val intervalMinutes = getAyahReminderIntervalMinutes(context)
        val triggerAtMillis = System.currentTimeMillis() + intervalMinutes * 60_000L
        val intent = Intent(context, HojatyAlarmReceiver::class.java).apply {
            putExtra("id", AYAH_REMINDER_ALARM_ID)
            putExtra("type", "ayah_reminder")
        }
        setAlarm(context, AYAH_REMINDER_ALARM_ID, triggerAtMillis, intent)
        Log.i(TAG, "Scheduled next Ayah reminder alarm in ${intervalMinutes}m at $triggerAtMillis")
    }

    fun pickRandomAyah(context: Context): Pair<String, String>? {
        val items = loadAyahReminderItems(context)
        if (items.isEmpty()) return null

        val prefs = getPrefs(context)
        val lastId = prefs.getString(KEY_LAST_AYAH_ID, null)
        val candidates = if (items.size > 1 && !lastId.isNullOrEmpty()) {
            items.filter { it.first != lastId }.ifEmpty { items }
        } else {
            items
        }

        val picked = candidates[Random.nextInt(candidates.size)]
        prefs.edit().putString(KEY_LAST_AYAH_ID, picked.first).apply()
        return Pair(picked.second, picked.third)
    }

    private fun loadAyahReminderItems(context: Context): List<Triple<String, String, String>> {
        val cached = getPrefs(context).getString(KEY_AYAH_REMINDER_ITEMS, null)
        if (!cached.isNullOrBlank()) {
            try {
                val array = JSONArray(cached)
                val list = ArrayList<Triple<String, String, String>>(array.length())
                for (i in 0 until array.length()) {
                    val obj = array.optJSONObject(i) ?: continue
                    val id = obj.optString("id", "")
                    val title = obj.optString("title", "").trim()
                    val body = obj.optString("body", "").trim()
                    if (body.isNotEmpty()) {
                        list.add(Triple(id.ifEmpty { "ayah_$i" }, title.ifEmpty { "آية وتدبر" }, body))
                    }
                }
                if (list.isNotEmpty()) return list
            } catch (e: Exception) {
                Log.w(TAG, "Failed to parse cached Ayah items: ${e.message}")
            }
        }

        return loadAyahsFromBundledAsset(context)
    }

    private fun loadAyahsFromBundledAsset(context: Context): List<Triple<String, String, String>> {
        return try {
            val raw = context.assets.open("flutter_assets/assets/data/daily_stories.json")
                .bufferedReader()
                .use { it.readText() }
            val array = JSONArray(raw)
            val list = ArrayList<Triple<String, String, String>>()
            for (i in 0 until array.length()) {
                val obj = array.optJSONObject(i) ?: continue
                if (obj.optString("category", "") != "ayah") continue
                val id = obj.optString("id", "ayah_$i")
                val label = obj.optString("category_label_ar", "آية وتدبر").ifBlank { "آية وتدبر" }
                val mainText = obj.optString("main_text", "").trim()
                val subText = obj.optString("sub_text", "").trim()
                val reference = obj.optString("reference", "").trim()
                if (mainText.isEmpty()) continue

                val title = if (reference.isNotEmpty()) "$label • $reference" else label
                val body = if (subText.isNotEmpty()) "﴿ $mainText ﴾\n$subText" else "﴿ $mainText ﴾"
                list.add(Triple(id, title, body))
            }
            list
        } catch (e: Exception) {
            Log.e(TAG, "Failed to load Ayahs from bundled daily_stories.json: ${e.message}")
            emptyList()
        }
    }

    // -------------------------------------------------------------------------
    // Occasions
    // -------------------------------------------------------------------------

    fun scheduleOccasion(
        context: Context,
        id: Int,
        triggerTimeMillis: Long,
        title: String,
        body: String
    ) {
        val intent = Intent(context, HojatyAlarmReceiver::class.java).apply {
            putExtra("id", id)
            putExtra("type", "occasion")
            putExtra("title", title)
            putExtra("body", body)
        }
        setAlarm(context, id, triggerTimeMillis, intent)
    }

    fun cancelAllOccasions(context: Context) {
        for (id in 200..300) {
            cancelAlarm(context, id * 10 + 1)
            cancelAlarm(context, id * 10 + 2)
        }
    }

    // -------------------------------------------------------------------------
    // Hifz Memorization Reminders (IDs 401..409)
    // -------------------------------------------------------------------------

    fun scheduleHifz(
        context: Context,
        id: Int,
        triggerTimeMillis: Long,
        title: String,
        body: String,
        surahId: Int
    ) {
        val intent = Intent(context, HojatyAlarmReceiver::class.java).apply {
            putExtra("id", id)
            putExtra("type", "hifz")
            putExtra("title", title)
            putExtra("body", body)
            putExtra("surahId", surahId)
        }
        setAlarm(context, id, triggerTimeMillis, intent)
    }

    fun cancelAllHifz(context: Context) {
        for (id in 401..409) {
            cancelAlarm(context, id)
        }
    }
}

