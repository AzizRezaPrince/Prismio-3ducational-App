import 'dart:io';

import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:go_router/go_router.dart';
import 'package:timezone/timezone.dart' as tz;

import '../generated/l10n.dart';
import '../main.dart'; // For flutterLocalNotificationsPlugin
import '../router/app_router.dart';
import 'logger.dart';
import 'permission_util.dart';

/// A utility class for handling local and push notifications.
class NotificationUtil {
  static GlobalKey<NavigatorState> navigatorKey = GlobalKey<NavigatorState>();
  static late FlutterLocalNotificationsPlugin _notificationsPlugin;

  /// Initializes local notifications and Firebase Messaging.
  static Future<void> initialize(FlutterLocalNotificationsPlugin plugin) async {
    _notificationsPlugin = plugin;
    // Request notification permissions
    await PermissionUtil.requestNotificationPermission();

    // Configure local notifications
    const AndroidInitializationSettings initializationSettingsAndroid =
        AndroidInitializationSettings('@mipmap/ic_launcher'); // App icon
    const DarwinInitializationSettings initializationSettingsIOS =
        DarwinInitializationSettings(
      requestAlertPermission: true,
      requestBadgePermission: true,
      requestSoundPermission: true,
    );
    const InitializationSettings initializationSettings = InitializationSettings(
      android: initializationSettingsAndroid,
      iOS: initializationSettingsIOS,
    );
    await plugin.initialize(
      initializationSettings,
      onDidReceiveNotificationResponse: _onDidReceiveNotificationResponse,
      onDidReceiveBackgroundNotificationResponse: _onDidReceiveBackgroundNotificationResponse,
    );

    // Configure Firebase Messaging
    await _setupFirebaseMessaging();
    AppLogger.log('NotificationUtil initialized.', level: Level.info);
  }

  static Future<void> _setupFirebaseMessaging() async {
    FirebaseMessaging.onBackgroundMessage(_firebaseMessagingBackgroundHandler);

    // Foreground message handling
    FirebaseMessaging.onMessage.listen((RemoteMessage message) {
      AppLogger.log('Got a message whilst in the foreground!', level: Level.info);
      AppLogger.log('Message data: ${message.data}', level: Level.debug);

      if (message.notification != null) {
        AppLogger.log('Message also contained a notification: ${message.notification}', level: Level.debug);
        _showLocalNotification(message);
      }
    });

    // Handle messages when the app is opened from a terminated state
    FirebaseMessaging.instance.getInitialMessage().then((RemoteMessage? message) {
      if (message != null) {
        AppLogger.log('App opened from terminated state by notification: ${message.data}', level: Level.info);
        _handleNotificationClick(message.data);
      }
    });

    // Handle messages when the app is opened from a background state
    FirebaseMessaging.onMessageOpenedApp.listen((RemoteMessage message) {
      AppLogger.log('App opened from background by notification: ${message.data}', level: Level.info);
      _handleNotificationClick(message.data);
    });

    // Get FCM Token
    await FirebaseMessaging.instance.getToken().then((token) {
      if (token != null) {
        AppLogger.log('FCM Token: $token', level: Level.info);
        // You would typically send this token to your backend
      }
    });

    // For iOS, request permission explicitly
    if (Platform.isIOS) {
      await FirebaseMessaging.instance.requestPermission();
    }
  }

  /// Handler for background messages. Must be a top-level function.
  @pragma('vm:entry-point')
  static Future<void> _firebaseMessagingBackgroundHandler(RemoteMessage message) async {
    await Firebase.initializeApp(); // Ensure Firebase is initialized in background
    AppLogger.log('Handling a background message: ${message.messageId}', level: Level.info);
    _onDidReceiveBackgroundNotificationResponse(NotificationResponse(
      id: message.hashCode,
      payload: message.data.toString(),
      notificationResponseType: NotificationResponseType.selectedNotification,
    ));
  }

  /// Shows a local notification based on a [RemoteMessage].
  static Future<void> _showLocalNotification(RemoteMessage message) async {
    final notification = message.notification;
    final android = message.notification?.android;

    if (notification != null && android != null) {
      _notificationsPlugin.show(
        notification.hashCode,
        notification.title,
        notification.body,
        NotificationDetails(
          android: AndroidNotificationDetails(
            'high_importance_channel', // id
            'High Importance Notifications', // title
            channelDescription: 'This channel is used for important notifications.',
            importance: Importance.max,
            priority: Priority.high,
            icon: android.smallIcon,
          ),
          iOS: const DarwinNotificationDetails(
            presentAlert: true,
            presentBadge: true,
            presentSound: true,
          ),
        ),
        payload: message.data.toString(), // Pass data as payload
      );
    }
  }

  /// Handles notification clicks when the app is in the foreground or background.
  @pragma('vm:entry-point')
  static void _onDidReceiveNotificationResponse(NotificationResponse notificationResponse) {
    if (notificationResponse.payload != null) {
      AppLogger.log('Notification foreground/background tap: ${notificationResponse.payload}', level: Level.info);
      // Parse payload and navigate
      // Example: {"route": "/home/notifications", "id": "123"}
      final Map<String, dynamic> data = _parsePayload(notificationResponse.payload!);
      _handleNotificationClick(data);
    }
  }

  /// Handles notification clicks when the app is in the background (terminated state).
  @pragma('vm:entry-point')
  static void _onDidReceiveBackgroundNotificationResponse(NotificationResponse notificationResponse) {
    if (notificationResponse.payload != null) {
      AppLogger.log('Notification background (terminated) tap: ${notificationResponse.payload}', level: Level.info);
      // Parse payload and navigate
      final Map<String, dynamic> data = _parsePayload(notificationResponse.payload!);
      _handleNotificationClick(data);
    }
  }

  /// Parses the payload string into a Map.
  static Map<String, dynamic> _parsePayload(String payload) {
    // This is a simple parsing. For complex JSON, use jsonDecode.
    // Assuming payload is a string representation of a map like "{key: value, key2: value2}"
    final Map<String, dynamic> data = {};
    final String cleanedPayload = payload.replaceAll('{', '').replaceAll('}', '');
    final List<String> pairs = cleanedPayload.split(', ');
    for (var pair in pairs) {
      final List<String> keyValue = pair.split(': ');
      if (keyValue.length == 2) {
        data[keyValue[0].trim()] = keyValue[1].trim();
      }
    }
    return data;
  }

  /// Navigates based on notification data.
  static void _handleNotificationClick(Map<String, dynamic> data) {
    // This assumes `AppRouter.router` is accessible globally or passed.
    // For background/terminated states, ensure your router is ready.
    // A common pattern is to defer navigation until the AuthBloc has determined initial state.
    String? route = data['route'];
    if (route != null) {
      AppRouter.router.go(route);
    } else {
      AppLogger.log('Notification payload did not contain a route.', level: Level.warning);
      // Default navigation, e.g., to home screen or notification list
      AppRouter.router.go('/home/notifications');
    }
  }

  /// Sends a local notification immediately.
  static Future<void> showInstantNotification({
    required String title,
    required String body,
    String? payload,
  }) async {
    const AndroidNotificationDetails androidPlatformChannelSpecifics =
        AndroidNotificationDetails(
      'instant_channel',
      'Instant Notifications',
      channelDescription: 'Channel for instant notifications',
      importance: Importance.high,
      priority: Priority.high,
      ticker: 'ticker',
    );
    const DarwinNotificationDetails iOSPlatformChannelSpecifics =
        DarwinNotificationDetails();
    const NotificationDetails platformChannelSpecifics = NotificationDetails(
        android: androidPlatformChannelSpecifics, iOS: iOSPlatformChannelSpecifics);
    await _notificationsPlugin.show(
      0, // id, unique for each notification
      title,
      body,
      platformChannelSpecifics,
      payload: payload,
    );
  }

  /// Schedules a notification to appear after a delay.
  static Future<void> scheduleNotification({
    required String title,
    required String body,
    required Duration delay,
    String? payload,
    int id = 0,
  }) async {
    final DateTime scheduledDate = DateTime.now().add(delay);

    const AndroidNotificationDetails androidPlatformChannelSpecifics =
        AndroidNotificationDetails(
      'scheduled_channel',
      'Scheduled Notifications',
      channelDescription: 'Channel for scheduled notifications',
      importance: Importance.high,
      priority: Priority.high,
    );
    const DarwinNotificationDetails iOSPlatformChannelSpecifics =
        DarwinNotificationDetails();
    const NotificationDetails platformChannelSpecifics = NotificationDetails(
        android: androidPlatformChannelSpecifics, iOS: iOSPlatformChannelSpecifics);

    await _notificationsPlugin.zonedSchedule(
      id,
      title,
      body,
      tz.TZDateTime.from(scheduledDate, tz.local),
      platformChannelSpecifics,
      payload: payload,
      androidScheduleMode: AndroidScheduleMode.exactAllowWhileIdle, // For Android, allows notification to fire even if device is idle
    );
    AppLogger.log('Notification scheduled for $scheduledDate', level: Level.info);
  }

  /// Cancels a specific scheduled notification.
  static Future<void> cancelNotification(int id) async {
    await _notificationsPlugin.cancel(id);
    AppLogger.log('Cancelled notification with id: $id', level: Level.info);
  }

  /// Cancels all pending notifications.
  static Future<void> cancelAllNotifications() async {
    await _notificationsPlugin.cancelAll();
    AppLogger.log('Cancelled all notifications.', level: Level.info);
  }
}
