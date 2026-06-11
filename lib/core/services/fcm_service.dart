import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/foundation.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:chat_user/core/services/notification_service.dart';

// Top-level function for handling background messages
// This must be a top-level function, not a class method
@pragma('vm:entry-point')
Future<void> firebaseMessagingBackgroundHandler(RemoteMessage message) async {
  // Only show a local notification for data-only messages.
  // Messages with a notification payload are already displayed by the OS automatically.
  if (message.notification == null) {
    await NotificationService.instance.showFromFCM(message);
  }
}

class FcmService {
  static final FcmService instance = FcmService._();
  FirebaseMessaging get _messaging => FirebaseMessaging.instance;

  FcmService._();

  /// Initialize FCM service
  Future<void> init() async {
    if (kIsWeb) return;

    // Request FCM permissions
    await requestPermission();

    // Set up background message handler
    FirebaseMessaging.onBackgroundMessage(firebaseMessagingBackgroundHandler);

    // Set up foreground message handler
    FirebaseMessaging.onMessage.listen((RemoteMessage message) {
      NotificationService.instance.showFromFCM(message);
    });

    // Handle notification taps when app is opened from terminated state
    _messaging.getInitialMessage().then((RemoteMessage? message) {
      if (message != null) {
        // Handle the message if needed
      }
    });

    // Handle notification taps when app is in background
    FirebaseMessaging.onMessageOpenedApp.listen((RemoteMessage message) {
      // Handle the message if needed
    });
  }

  /// Request notification permissions
  Future<bool> requestPermission() async {
    if (kIsWeb) return false;

    // Request FCM permissions
    final fcmSettings = await _messaging.requestPermission(
      alert: true,
      badge: true,
      sound: true,
    );

    // Request Android 13+ notification permission
    if (await Permission.notification.isDenied) {
      await Permission.notification.request();
    }

    return fcmSettings.authorizationStatus == AuthorizationStatus.authorized &&
        await Permission.notification.isGranted;
  }

  /// Get FCM token
  Future<String?> getToken() async {
    if (kIsWeb) return null;

    try {
      return await _messaging.getToken();
    } catch (e) {
      return null;
    }
  }

  /// Delete FCM token (for logout)
  Future<void> deleteToken() async {
    if (kIsWeb) return;

    try {
      await _messaging.deleteToken();
    } catch (e) {
      // Ignore errors
    }
  }

  Stream<String> get onTokenRefresh {
    if (kIsWeb) return const Stream<String>.empty();
    return _messaging.onTokenRefresh;
  }
}
