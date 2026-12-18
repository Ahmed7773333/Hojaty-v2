package com.wolfdev.hojaty

import android.content.BroadcastReceiver
import android.content.Context
import android.content.Intent
import android.util.Log

class HojatyAlarmReceiver : BroadcastReceiver() {
    companion object {
        private const val TAG = "HojatyAlarmReceiver"
    }

    override fun onReceive(context: Context, intent: Intent) {
        val id = intent.getIntExtra("id", -1)
        val type = intent.getStringExtra("type") ?: ""
        val title = intent.getStringExtra("title") ?: ""
        val body = intent.getStringExtra("body") ?: ""
        val soundId = intent.getStringExtra("soundId")
        val soundPath = intent.getStringExtra("soundPath")

        Log.i(TAG, "Alarm triggered! ID: $id, type: $type, title: $title")

        when (type) {
            "prayer" -> {
                HojatyNotificationHelper.showPrayerNotification(
                    context = context,
                    id = if (id != -1) id else 100,
                    title = title.ifEmpty { "حان الآن وقت الصلاة" },
                    body = body.ifEmpty { "حي على الصلاة، حي على الفلاح" },
                    soundId = soundId,
                    soundPath = soundPath
                )
                PrayerWidgetProvider.refreshAllWidgets(context)
            }
            "pre_prayer" -> {
                HojatyNotificationHelper.showPrePrayerNotification(
                    context = context,
                    id = if (id != -1) id else 150,
                    title = title.ifEmpty { "اقترب موعد الصلاة" },
                    body = body.ifEmpty { "استعد للصلاة" }
                )
            }
            "salawat" -> {
                HojatyNotificationHelper.showSalawatNotification(
                    context = context,
                    id = HojatyAlarmScheduler.SALAWAT_ALARM_ID,
                    title = title.ifEmpty { "الصلاة على النبي ﷺ" },
                    body = body.ifEmpty { "اللهم صلِّ وسلِّم وبارك على سيدنا محمد وعلى آله وصحبه أجمعين" }
                )
                // Schedule next hourly reminder
                HojatyAlarmScheduler.scheduleNextHourlySalawat(context)
            }
            "ayah_reminder" -> {
                if (HojatyAlarmScheduler.isAyahReminderEnabled(context)) {
                    val picked = HojatyAlarmScheduler.pickRandomAyah(context)
                    if (picked != null) {
                        HojatyNotificationHelper.showAyahReminderNotification(
                            context = context,
                            id = HojatyAlarmScheduler.AYAH_REMINDER_ALARM_ID,
                            title = picked.first,
                            body = picked.second
                        )
                    }
                    HojatyAlarmScheduler.scheduleNextAyahReminder(context)
                }
            }
            "occasion" -> {
                HojatyNotificationHelper.showOccasionNotification(
                    context = context,
                    id = if (id != -1) id else 200,
                    title = title.ifEmpty { "مناسبة إسلامية" },
                    body = body
                )
            }
            "hifz" -> {
                val surahId = intent.getIntExtra("surahId", 0)
                HojatyNotificationHelper.showHifzNotification(
                    context = context,
                    id = if (id != -1) id else 401,
                    title = title.ifEmpty { "رحلة حفظ القرآن" },
                    body = body.ifEmpty { "حان وقت وردك اليومي في حفظ القرآن الكريم" },
                    surahId = surahId
                )
            }
            else -> {
                Log.w(TAG, "Unknown alarm type: $type")
            }
        }
    }
}

