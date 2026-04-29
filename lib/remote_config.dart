import 'package:firebase_remote_config/firebase_remote_config.dart';
import 'package:flutter/foundation.dart';

/// Key used for app status in Firebase Remote Config
const String _kAppStatusKey = 'app_status';

/// Get current app status from Remote Config
bool get isStatus {
  try {
    return FirebaseRemoteConfig.instance.getBool(_kAppStatusKey);
  } catch (e) {
    debugPrint("Error getting app_status: $e");
    return true; // Fallback to true so we don't block the app
  }
}

/// Automatically decide maintenance based on build mode
bool get isUnderMaintenance {
  if (kDebugMode) {
    return !isStatus; // If status is false, it's under maintenance
  } else {
    return false;
  }
}

/// Initialize and fetch Remote Config values
Future<void> fetchAndActivate() async {
  try {
    final remoteConfig = FirebaseRemoteConfig.instance;

    await remoteConfig.setConfigSettings(
      RemoteConfigSettings(
        fetchTimeout: const Duration(seconds: 10), // Reduced timeout
        minimumFetchInterval: const Duration(seconds: 0),
      ),
    );



    await remoteConfig.setDefaults(const {
      _kAppStatusKey: true,
    });

    await remoteConfig.fetchAndActivate();

    debugPrint("RemoteConfig -> $_kAppStatusKey: ${remoteConfig.getBool(_kAppStatusKey)}");
  } catch (e) {
    debugPrint("RemoteConfig initialization error: $e");
    // Re-throw if you want main() to catch it, which it will.
    rethrow;
  }
}