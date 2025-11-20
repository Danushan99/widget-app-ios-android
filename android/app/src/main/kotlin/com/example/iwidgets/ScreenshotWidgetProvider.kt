package com.example.iwidgets

import android.appwidget.AppWidgetManager
import android.appwidget.AppWidgetProvider
import android.content.Context
import android.content.Intent
import android.widget.RemoteViews
import android.app.PendingIntent
import android.graphics.BitmapFactory
import android.view.View
import java.io.File

class ScreenshotWidgetProvider : AppWidgetProvider() {

    override fun onUpdate(
        context: Context,
        appWidgetManager: AppWidgetManager,
        appWidgetIds: IntArray
    ) {
        appWidgetIds.forEach { widgetId ->
            updateScreenshotWidget(context, appWidgetManager, widgetId)
        }
    }

    private fun updateScreenshotWidget(
        context: Context,
        appWidgetManager: AppWidgetManager,
        widgetId: Int
    ) {
        val views = RemoteViews(context.packageName, R.layout.screenshot_widget_layout).apply {

            // Get screenshot path from SharedPreferences
            val prefs = context.getSharedPreferences("FlutterSharedPreferences", Context.MODE_PRIVATE)
            val imagePath = prefs.getString("flutter.screenshot_path", null)

            if (!imagePath.isNullOrEmpty()) {
                // Try to load the image
                val imageFile = File(imagePath)
                if (imageFile.exists()) {
                    try {
                        val bitmap = BitmapFactory.decodeFile(imagePath)
                        if (bitmap != null) {
                            // Show image
                            setImageViewBitmap(R.id.widget_screenshot_image, bitmap)
                            setViewVisibility(R.id.widget_screenshot_placeholder, View.GONE)

                            // Show label with overlay
                            val label = prefs.getString("flutter.screenshot_label", "Screenshot") ?: "Screenshot"
                            setTextViewText(R.id.widget_screenshot_label, label)
                            setViewVisibility(R.id.widget_screenshot_label, View.VISIBLE)
                            setViewVisibility(R.id.widget_screenshot_overlay, View.VISIBLE)
                        } else {
                            showPlaceholder()
                        }
                    } catch (e: Exception) {
                        showPlaceholder()
                    }
                } else {
                    showPlaceholder()
                }
            } else {
                showPlaceholder()
            }

            // Set click listener to open app
            val intent = Intent(context, MainActivity::class.java)
            val pendingIntent = PendingIntent.getActivity(
                context,
                0,
                intent,
                PendingIntent.FLAG_UPDATE_CURRENT or PendingIntent.FLAG_IMMUTABLE
            )
            setOnClickPendingIntent(R.id.widget_screenshot_image, pendingIntent)
        }

        appWidgetManager.updateAppWidget(widgetId, views)
    }

    private fun RemoteViews.showPlaceholder() {
        setViewVisibility(R.id.widget_screenshot_placeholder, View.VISIBLE)
        setViewVisibility(R.id.widget_screenshot_label, View.GONE)
        setViewVisibility(R.id.widget_screenshot_overlay, View.GONE)
    }
}
