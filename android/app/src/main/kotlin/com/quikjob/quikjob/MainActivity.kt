package com.quikjob.quikjob

import android.content.ActivityNotFoundException
import android.content.Intent
import android.net.Uri
import android.os.Bundle
import io.flutter.embedding.android.FlutterActivity
import io.flutter.embedding.engine.FlutterEngine
import io.flutter.plugin.common.MethodChannel

class MainActivity : FlutterActivity() {
    override fun configureFlutterEngine(flutterEngine: FlutterEngine) {
        super.configureFlutterEngine(flutterEngine)
        // called from lib/features/tools/site_page.dart
        MethodChannel(flutterEngine.dartExecutor.binaryMessenger, "quikjob/browser").setMethodCallHandler { call, result ->
            when (call.method) {
                "open" -> result.success(openInBrowser(Uri.parse(call.arguments as String), tab = false))
                "tab" -> result.success(openInBrowser(Uri.parse(call.arguments as String), tab = true))
                else -> result.notImplemented()
            }
        }
    }

    /** The default browser, never this app, although App Links make this app the opener of the website's links. */
    private fun openInBrowser(uri: Uri, tab: Boolean): Boolean {
        val intent = Intent(Intent.ACTION_VIEW, uri)
        // the selector picks the app: only a browser opens "any https page"
        intent.selector = Intent(Intent.ACTION_VIEW, Uri.fromParts("https", "", null)).addCategory(Intent.CATEGORY_BROWSABLE)
        // this extra, even empty, is what makes it a Custom Tab
        if (tab) intent.putExtras(Bundle().apply { putBinder("android.support.customtabs.extra.SESSION", null) })
        return try {
            startActivity(intent)
            true
        } catch (_: ActivityNotFoundException) {
            false
        }
    }
}
