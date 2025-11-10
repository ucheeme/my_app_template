
import 'dart:io';

import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/foundation.dart';
// import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:flutter/material.dart';

class NotificationService {
  // Singleton instance
  static final NotificationService _instance = NotificationService._internal();

  // Factory constructor
  factory NotificationService() => _instance;

  // Private constructor
  NotificationService._internal();

  // Firebase and local notification references
  static final FirebaseMessaging firebaseMessaging = FirebaseMessaging.instance;
  // static final FlutterLocalNotificationsPlugin _flutterLocalNotificationsPlugin =
  // FlutterLocalNotificationsPlugin();

  // Notifier for custom in-app messages
  static final ValueNotifier<RemoteMessage?> foregroundMessageNotifier = ValueNotifier(null);

  static Future<void> initialize() async {
    // Request notification permissions
    NotificationSettings settings = await firebaseMessaging.requestPermission(
      alert: true,
      badge: true,
      sound: true,
    );

    if (settings.authorizationStatus == AuthorizationStatus.denied) {
      debugPrint("Notification permission denied");
      return;
    }

    if (settings.authorizationStatus == AuthorizationStatus.authorized) {
      debugPrint("User granted permission");

      // Get APNS token on iOS
      if (defaultTargetPlatform == TargetPlatform.iOS) {
        final apnsToken = await firebaseMessaging.getAPNSToken();
        debugPrint('APNS Token: $apnsToken');
      }

      // Get FCM token
      final fcmToken = await firebaseMessaging.getToken();
      debugPrint('FCM Token: $fcmToken');
    } else {
      debugPrint('User declined or has not accepted permission');
    }

    // Configure local notifications
    // _configureLocalNotifications();




    // Foreground message handler
    FirebaseMessaging.onMessage.listen((RemoteMessage message) {
      debugPrint("Received foreground message: ${message.notification?.title}");
      // _showNotification(message);

      // Trigger in-app notifier
      foregroundMessageNotifier.value = message;
    });

    // App opened from background via notification
    FirebaseMessaging.onMessageOpenedApp.listen((RemoteMessage message) {
      debugPrint("Notification tapped in background: ${message.data}");
      _handleNotificationTap(message);
    });

    // App launched from terminated state via notification
    RemoteMessage? initialMessage = await firebaseMessaging.getInitialMessage();
    if (initialMessage != null) {
      debugPrint("Launched from terminated state via notification: ${initialMessage.data}");
      _handleNotificationTap(initialMessage);
    }
  }

  // static void _configureLocalNotifications() {
  //   const AndroidInitializationSettings androidInitSettings =
  //   AndroidInitializationSettings('@mipmap/ic_launcher');
  //
  //   const InitializationSettings initSettings =
  //   InitializationSettings(android: androidInitSettings);
  //
  //   _flutterLocalNotificationsPlugin.initialize(
  //     initSettings,
  //     onDidReceiveNotificationResponse: (payload) {
  //       debugPrint("Notification tapped: $payload");
  //     },
  //   );
  // }

  // static Future<void> _showNotification(RemoteMessage message) async {
  //   const AndroidNotificationDetails androidDetails = AndroidNotificationDetails(
  //     'channel_id',
  //     'channel_name',
  //     importance: Importance.max,
  //     priority: Priority.high,
  //   );
  //
  //   const NotificationDetails notificationDetails = NotificationDetails(android: androidDetails);
  //
  //   await _flutterLocalNotificationsPlugin.show(
  //     0,
  //     message.notification?.title ?? "No Title",
  //     message.notification?.body ?? "No Body",
  //     notificationDetails,
  //   );
  // }

  static void _handleNotificationTap(RemoteMessage message) {
    debugPrint("Handling notification tap with data: ${message.data}");
    // Navigate to a screen or perform an action as needed
  }
}
