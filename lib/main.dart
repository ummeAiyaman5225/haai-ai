import 'package:flutter/material.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:haai/remote_config.dart';
import 'package:firebase_core/firebase_core.dart';
import 'app/routes/app_pages.dart';
import 'app/theme/app_theme.dart';
import 'firebase_options.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // Initialize Services
  try {
    // Initialize Firebase
    await Firebase.initializeApp(
      options: DefaultFirebaseOptions.currentPlatform,
    );

    // Initialize Remote Config
    await fetchAndActivate();
  } catch (e) {
    debugPrint("Firebase/RemoteConfig Error: $e");
    // App continues even if Firebase fails
  }

  // Load .env file (bundled as a Flutter asset)
  await dotenv.load(fileName: '.env');

  // Initialize local storage
  await GetStorage.init();

  runApp(const HaaiApp());
}

class HaaiApp extends StatelessWidget {
  const HaaiApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      title: 'HAAI',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.darkTheme,
      initialRoute: AppPages.INITIAL,
      getPages: AppPages.routes,
      defaultTransition: Transition.cupertino,
    );
  }
}