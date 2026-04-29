import 'package:firebase_remote_config/firebase_remote_config.dart';
import 'package:flutter/foundation.dart';

class RemoteConfigService {
  static FirebaseRemoteConfig get _remoteConfig =>
      FirebaseRemoteConfig.instance;

  /// Initialize Remote Config
  static Future<void> init() async {
    try {
      await _remoteConfig.setConfigSettings(
        RemoteConfigSettings(
          fetchTimeout: const Duration(seconds: 30),
          minimumFetchInterval: const Duration(seconds: 0), // for testing
        ),
      );

      await _remoteConfig.setDefaults(const {
        'app_status': true,
      });

      await _remoteConfig.fetchAndActivate();

      debugPrint(
        "RemoteConfig -> app_status: ${_remoteConfig.getBool('app_status')}",
      );
    } catch (e) {
      debugPrint("RemoteConfig Error: $e");
    }
  }

  /// Get App Status
  static bool get isAppEnabled {
    try {
      return _remoteConfig.getBool('app_status');
    } catch (_) {
      return true; // fallback (never break app)
    }
  }
}