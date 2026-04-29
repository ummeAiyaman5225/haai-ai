import 'package:firebase_remote_config/firebase_remote_config.dart';
import 'package:flutter/foundation.dart';

bool get isAppStatus =>
    FirebaseRemoteConfig.instance.getBool('app_status');

bool get isStatusManagement {
  if (kDebugMode) {
    return isAppStatus;
    print("status true");
  } else {
    return false;
    print("status false");
  }
}