import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';

class NotificationService {
  static final _notifications = FlutterLocalNotificationsPlugin();
  static final NotificationService instance = NotificationService._();

  NotificationService._();

  Future<void> init() async {
    const androidSettings = AndroidInitializationSettings(
      '@mipmap/ic_launcher',
    );
    const iosSettings = DarwinInitializationSettings(
      requestAlertPermission: true,
      requestBadgePermission: true,
      requestSoundPermission: true,
    );
    const settings = InitializationSettings(
      android: androidSettings,
      iOS: iosSettings,
    );

    await _notifications.initialize(
      settings,
      onDidReceiveNotificationResponse: (details) {
        // Handle notification tap if needed
      },
    );

    const androidChannel = AndroidNotificationChannel(
      'basic_channel',
      'Basic Notifications',
      description: 'Channel for simple test notifications',
      importance: Importance.high,
    );

    await _notifications
        .resolvePlatformSpecificImplementation<
          AndroidFlutterLocalNotificationsPlugin
        >()
        ?.createNotificationChannel(androidChannel);
  }

  Future<void> show(String title, String body) async {
    const details = NotificationDetails(
      android: AndroidNotificationDetails(
        'basic_channel',
        'Basic Notifications',
        importance: Importance.high,
        priority: Priority.high,
      ),
    );

    await _notifications.show(0, title, body, details);
  }

  // Display notification from Firebase Cloud Messaging
  Future<void> showFromFCM(RemoteMessage message) async {
    final notification = message.notification;
    final android = message.notification?.android;

    if (notification != null) {
      final notificationDetails = NotificationDetails(
        android: AndroidNotificationDetails(
          'basic_channel',
          'Basic Notifications',
          channelDescription: 'Channel for simple test notifications',
          importance: Importance.high,
          priority: Priority.high,
          icon: android?.smallIcon ?? '@mipmap/ic_launcher',
        ),
      );

      await _notifications.show(
        message.hashCode,
        notification.title ?? 'Notification',
        notification.body ?? '',
        notificationDetails,
      );
    }
  }
}
