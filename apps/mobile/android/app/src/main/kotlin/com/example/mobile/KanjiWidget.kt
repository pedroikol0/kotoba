package com.example.mobile

import android.app.PendingIntent
import android.appwidget.AppWidgetManager
import android.appwidget.AppWidgetProvider
import android.content.ComponentName
import android.content.Context
import android.content.Intent
import android.widget.RemoteViews
import org.json.JSONObject
import java.text.SimpleDateFormat
import java.util.Date
import java.util.Locale

/**
 * The kanji of the day on the home screen. The app writes the coming days
 * (see kanji_widget.dart), so the widget never has to run Flutter.
 */
class KanjiWidget : AppWidgetProvider() {
    override fun onUpdate(context: Context, manager: AppWidgetManager, ids: IntArray) {
        for (id in ids) manager.updateAppWidget(id, views(context))
    }

    companion object {
        private const val PREFS = "kippu_widget"
        private const val KEY = "days"

        fun save(context: Context, json: String) {
            context.getSharedPreferences(PREFS, Context.MODE_PRIVATE)
                .edit().putString(KEY, json).apply()
            val manager = AppWidgetManager.getInstance(context)
            val ids = manager.getAppWidgetIds(ComponentName(context, KanjiWidget::class.java))
            for (id in ids) manager.updateAppWidget(id, views(context))
        }

        private fun views(context: Context): RemoteViews {
            val views = RemoteViews(context.packageName, R.layout.kanji_widget)
            val open = Intent(context, MainActivity::class.java)
            views.setOnClickPendingIntent(
                android.R.id.background,
                PendingIntent.getActivity(context, 0, open, PendingIntent.FLAG_IMMUTABLE),
            )

            // Before the app has been opened once there is nothing to show.
            val stored = context.getSharedPreferences(PREFS, Context.MODE_PRIVATE)
                .getString(KEY, null) ?: return views
            try {
                val data = JSONObject(stored)
                val days = data.getJSONArray("days")
                if (days.length() == 0) return views
                val today = SimpleDateFormat("yyyy-MM-dd", Locale.US).format(Date())
                // Away for longer than the list: go round it again.
                var day = days.getJSONObject(
                    (System.currentTimeMillis() / 86_400_000L % days.length()).toInt(),
                )
                for (i in 0 until days.length()) {
                    if (days.getJSONObject(i).getString("date") == today) {
                        day = days.getJSONObject(i)
                    }
                }
                views.setTextViewText(R.id.widget_label, data.getString("label"))
                views.setTextViewText(R.id.widget_kanji, day.getString("kanji"))
                views.setTextViewText(R.id.widget_meaning, day.getString("meaning"))
                views.setTextViewText(R.id.widget_reading, day.getString("reading"))
            } catch (e: Exception) {
                // A list that cannot be read leaves the placeholder.
            }
            return views
        }
    }
}
