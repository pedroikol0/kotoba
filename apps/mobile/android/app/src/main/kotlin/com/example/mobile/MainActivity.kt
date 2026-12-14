package com.example.mobile

import android.appwidget.AppWidgetManager
import android.content.ClipData
import android.content.ComponentName
import android.content.Intent
import android.os.Build
import androidx.core.content.FileProvider
import io.flutter.embedding.android.FlutterActivity
import io.flutter.embedding.engine.FlutterEngine
import io.flutter.plugin.common.MethodChannel
import java.io.File

class MainActivity : FlutterActivity() {
    override fun configureFlutterEngine(flutterEngine: FlutterEngine) {
        super.configureFlutterEngine(flutterEngine)
        val messenger = flutterEngine.dartExecutor.binaryMessenger

        MethodChannel(messenger, "kippu/share").setMethodCallHandler { call, result ->
            val bytes = call.argument<ByteArray>("bytes")
            val name = call.argument<String>("name")
            if (call.method != "image" || bytes == null || name == null) {
                result.notImplemented()
                return@setMethodCallHandler
            }
            try {
                shareImage(bytes, File(name).name, call.argument<String>("text") ?: "")
                result.success(null)
            } catch (e: Exception) {
                result.error("share", e.message, null)
            }
        }

        MethodChannel(messenger, "kippu/widget").setMethodCallHandler { call, result ->
            when (call.method) {
                "update" -> {
                    KanjiWidget.save(this, call.arguments as String)
                    result.success(null)
                }
                "pin" -> result.success(pinWidget())
                else -> result.notImplemented()
            }
        }
    }

    private fun shareImage(bytes: ByteArray, name: String, text: String) {
        val file = File(File(cacheDir, "shared").apply { mkdirs() }, name)
        file.writeBytes(bytes)
        val uri = FileProvider.getUriForFile(this, "$packageName.share", file)
        val send = Intent(Intent.ACTION_SEND)
            .setType("image/png")
            .putExtra(Intent.EXTRA_STREAM, uri)
            .putExtra(Intent.EXTRA_TEXT, text)
            .addFlags(Intent.FLAG_GRANT_READ_URI_PERMISSION)
        send.clipData = ClipData.newRawUri(name, uri)
        startActivity(Intent.createChooser(send, null))
    }

    /** Asks the launcher to place the widget. False when it cannot be asked. */
    private fun pinWidget(): Boolean {
        if (Build.VERSION.SDK_INT < Build.VERSION_CODES.O) return false
        val manager = getSystemService(AppWidgetManager::class.java) ?: return false
        if (!manager.isRequestPinAppWidgetSupported) return false
        return manager.requestPinAppWidget(ComponentName(this, KanjiWidget::class.java), null, null)
    }
}
