import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'core/app_theme.dart';
import 'screens/splash_screen.dart';
import 'services/notification_service.dart';
import 'package:firebase_messaging/firebase_messaging.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // ✅ Fast, required initialization
  await Firebase.initializeApp();

  // ✅ Register background handler (must be early)
  FirebaseMessaging.onBackgroundMessage(
    firebaseMessagingBackgroundHandler,
  );

  // ✅ SHOW UI IMMEDIATELY
  runApp(const MyApp());

  // 🔥 Run heavy work AFTER first frame
  Future.microtask(() async {
    try {
      await NotificationService.initialize();
    } catch (e) {
      debugPrint("Notification init error: $e");
    }
  });
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Bhagyalakshmi Pat Sanstha',
      theme: AppTheme.lightTheme,
      home: const SplashScreen(),
      debugShowCheckedModeBanner: false,
    );
  }
}
