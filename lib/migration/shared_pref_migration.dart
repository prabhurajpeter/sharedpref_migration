import 'package:flutter/services.dart';

class SharedPrefMigration {
  static const MethodChannel _channel = MethodChannel(
    "com.example.sharedpref/migrate_prefs",
  );

  Future<Map<String, dynamic>?> getOldData() async {
    try {
      final data = await _channel.invokeMethod<Map>("getOldUserData");
      if (data == null) return null;
      return Map<String, dynamic>.from(data);
    } catch (e) {
      print("Error reading old prefs: $e");
      return null;
    }
  }

  Future<void> clearOldData() async {
    try {
      await _channel.invokeMethod("clearOldUserData");
    } catch (_) {}
  }
}
