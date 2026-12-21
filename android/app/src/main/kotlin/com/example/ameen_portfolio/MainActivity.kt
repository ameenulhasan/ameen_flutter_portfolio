package com.example.ameen_portfolio

import android.content.ActivityNotFoundException
import android.content.Intent
import androidx.core.content.FileProvider
import io.flutter.embedding.android.FlutterActivity
import io.flutter.embedding.engine.FlutterEngine
import io.flutter.plugin.common.MethodChannel
import java.io.File

class MainActivity : FlutterActivity() {
    override fun configureFlutterEngine(flutterEngine: FlutterEngine) {
        super.configureFlutterEngine(flutterEngine)
        MethodChannel(
            flutterEngine.dartExecutor.binaryMessenger,
            "ameen_portfolio/pdf_opener"
        ).setMethodCallHandler { call, result ->
            if (call.method == "openPdf") {
                val fileName = call.argument<String>("fileName") ?: "Ameenul_Hasan_Resume.pdf"
                val bytes = call.argument<ByteArray>("bytes")
                if (bytes == null) {
                    result.success(false)
                    return@setMethodCallHandler
                }
                try {
                    val outFile = File(cacheDir, fileName)
                    outFile.writeBytes(bytes)
                    val uri = FileProvider.getUriForFile(
                        this,
                        "$packageName.fileprovider",
                        outFile
                    )
                    val intent = Intent(Intent.ACTION_VIEW).apply {
                        setDataAndType(uri, "application/pdf")
                        addFlags(
                            Intent.FLAG_GRANT_READ_URI_PERMISSION or
                                Intent.FLAG_ACTIVITY_NEW_TASK
                        )
                    }
                    try {
                        startActivity(intent)
                        result.success(true)
                    } catch (_: ActivityNotFoundException) {
                        val chooser = Intent.createChooser(intent, "Open Resume PDF").apply {
                            addFlags(Intent.FLAG_ACTIVITY_NEW_TASK)
                        }
                        try {
                            startActivity(chooser)
                            result.success(true)
                        } catch (_: ActivityNotFoundException) {
                            result.success(false)
                        }
                    }
                } catch (_: Exception) {
                    result.success(false)
                }
            } else {
                result.notImplemented()
            }
        }
    }
}

