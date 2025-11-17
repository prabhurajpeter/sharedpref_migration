package com.example.sharedpref

import android.content.SharedPreferences
import io.flutter.embedding.android.FlutterActivity
import io.flutter.embedding.engine.FlutterEngine
import io.flutter.plugin.common.MethodChannel

class MainActivity : FlutterActivity() {

    private val CHANNEL = "com.example.sharedpref/migrate_prefs"

    override fun configureFlutterEngine(flutterEngine: FlutterEngine) {
        super.configureFlutterEngine(flutterEngine)

        MethodChannel(flutterEngine.dartExecutor.binaryMessenger, CHANNEL)
            .setMethodCallHandler { call, result ->
                when (call.method) {

                    "getOldUserData" -> {
                        val prefs: SharedPreferences =
                            getSharedPreferences("UserData", MODE_PRIVATE)

                        val map = HashMap<String, String?>()
                        map["name"] = prefs.getString("name", null)
                        map["age"] = prefs.getString("age", null)
                        map["email"] = prefs.getString("email", null)

                        println("OLD PREF CONTENT: $map")

                        result.success(map)
                    }

                    "clearOldUserData" -> {
                        val prefs = getSharedPreferences("UserData", MODE_PRIVATE)
                        prefs.edit().clear().apply()
                        result.success(true)
                    }

                    else -> result.notImplemented()
                }
            }
    }
}
