// ignore_for_file: use_build_context_synchronously

import 'dart:convert';
import 'dart:io';

import 'package:bizkit/core/routes/routes.dart';
import 'package:bizkit/module/module_manager/application/controller/module_controller.dart';
import 'package:bizkit/utils/constants/constant.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:get/get.dart';
import 'package:go_router/go_router.dart';
import 'package:timezone/timezone.dart' as tz;
import 'package:timezone/data/latest.dart' as tz;

part 'notification_navigation/notification_navigation.dart';

class NotificationServices {
  static final NotificationServices _instance =
      NotificationServices._internal();
  factory NotificationServices() => _instance;
  NotificationServices._internal();

  // Firebase messaging instance
  final FirebaseMessaging _messaging = FirebaseMessaging.instance;

  // Local notifications plugin
  final FlutterLocalNotificationsPlugin _flutterLocalNotificationsPlugin =
      FlutterLocalNotificationsPlugin();

  // Navigation key for global navigation
  static GlobalKey<NavigatorState>? navigatorKey;

  // Custom notification channels
  static const String _defaultChannelId = 'default_channel';
  static const String _highPriorityChannelId = 'high_priority_channel';
  static const String _messageChannelId = 'message_channel';

  // Initialize the notification service
  Future<void> initialize(GlobalKey<NavigatorState> navKey) async {
    navigatorKey = navKey;

    // Initialize timezone data
    tz.initializeTimeZones();

    await _initializeLocalNotifications();
    await _createNotificationChannels();
    _setupFirebaseListeners();
  }

  // Initialize local notifications
  Future<void> _initializeLocalNotifications() async {
    const AndroidInitializationSettings androidSettings =
        AndroidInitializationSettings('@mipmap/ic_launcher');

    const DarwinInitializationSettings iosSettings =
        DarwinInitializationSettings(
      requestAlertPermission: true,
      requestBadgePermission: true,
      requestSoundPermission: true,
    );

    const InitializationSettings initSettings = InitializationSettings(
      android: androidSettings,
      iOS: iosSettings,
    );

    await _flutterLocalNotificationsPlugin.initialize(
      initSettings,
      onDidReceiveNotificationResponse: _onNotificationTapped,
    );
  }

  // Create notification channels for Android
  Future<void> _createNotificationChannels() async {
    if (Platform.isAndroid) {
      // Default channel
      const AndroidNotificationChannel defaultChannel =
          AndroidNotificationChannel(
        _defaultChannelId,
        'Default Notifications',
        description: 'Default notification channel',
        importance: Importance.defaultImportance,
      );

      // High priority channel
      const AndroidNotificationChannel highPriorityChannel =
          AndroidNotificationChannel(
        _highPriorityChannelId,
        'High Priority Notifications',
        description: 'High priority notifications for important updates',
        importance: Importance.high,
        playSound: true,
        enableVibration: true,
      );

      // Message channel
      const AndroidNotificationChannel messageChannel =
          AndroidNotificationChannel(
        _messageChannelId,
        'Message Notifications',
        description: 'Notifications for new messages',
        importance: Importance.high,
        playSound: true,
        enableVibration: true,
        showBadge: true,
      );

      await _flutterLocalNotificationsPlugin
          .resolvePlatformSpecificImplementation<
              AndroidFlutterLocalNotificationsPlugin>()
          ?.createNotificationChannel(defaultChannel);

      await _flutterLocalNotificationsPlugin
          .resolvePlatformSpecificImplementation<
              AndroidFlutterLocalNotificationsPlugin>()
          ?.createNotificationChannel(highPriorityChannel);

      await _flutterLocalNotificationsPlugin
          .resolvePlatformSpecificImplementation<
              AndroidFlutterLocalNotificationsPlugin>()
          ?.createNotificationChannel(messageChannel);
    }
  }

  // Setup Firebase messaging listeners
  void _setupFirebaseListeners() {
    // Handle foreground messages
    FirebaseMessaging.onMessage.listen(_handleForegroundMessage);

    // Handle background message taps
    FirebaseMessaging.onMessageOpenedApp.listen(_handleBackgroundMessageTap);

    // Handle token refresh
    _messaging.onTokenRefresh.listen(_handleTokenRefresh);
  }

  // Handle foreground messages
  Future<void> _handleForegroundMessage(RemoteMessage message) async {
    if (kDebugMode) {
      print('Foreground message received: ${message.notification?.title}');
      print('Message data: ${message.data}');
    }

    if (Platform.isAndroid) {
      await _showLocalNotification(message);
    } else if (Platform.isIOS) {
      await _setForegroundNotificationPresentationOptions();
    }
  }

  // Handle notification tap
  void _onNotificationTapped(NotificationResponse response) {
    if (kDebugMode) {
      print('Notification tapped: ${response.payload}');
    }

    if (response.payload != null) {
      _navigateBasedOnPayload(response.payload!);
    }
  }

  // Handle background message tap
  void _handleBackgroundMessageTap(RemoteMessage message) {
    if (kDebugMode) {
      print('Background message tapped: ${message.data}');
    }
    NotificationNavigation.navigationBasedOnNotificationData(message.data,
        navigatorKey: navigatorKey);
  }

  // Navigate based on notification payload
  void _navigateBasedOnPayload(String payload) {
    try {
      final data = jsonDecode(payload) as Map<String, dynamic>;
      NotificationNavigation.navigationBasedOnNotificationData(data,
          navigatorKey: navigatorKey);
    } catch (e) {
      if (kDebugMode) {
        print('Error parsing notification payload: $e');
      }
    }
  }

  // Show local notification with custom styling
  Future<void> _showLocalNotification(RemoteMessage message) async {
    final notification = message.notification;
    if (notification == null) return;

    // Determine channel based on message data
    String channelId = _getChannelId(message.data);

    // Create payload with navigation data
    String payload = jsonEncode(message.data);

    // Android notification details with custom styling
    AndroidNotificationDetails androidDetails = AndroidNotificationDetails(
      channelId,
      _getChannelName(channelId),
      channelDescription: _getChannelDescription(channelId),
      importance: _getImportance(channelId),
      priority: Priority.high,
      playSound: true,
      enableVibration: true,
      showWhen: true,
      when: DateTime.now().millisecondsSinceEpoch,
      usesChronometer: false,
      autoCancel: true,
      ongoing: false,
      showProgress: false,
      maxProgress: 0,
      progress: 0,
      indeterminate: false,
      channelAction: AndroidNotificationChannelAction.createIfNotExists,
      enableLights: true,
      color: Colors.black,
      ledColor: Colors.black,
      ledOnMs: 1000,
      ledOffMs: 500,
      ticker: notification.title,
      visibility: NotificationVisibility.public,
      timeoutAfter: null,
      category: AndroidNotificationCategory.message,
      fullScreenIntent: false,
      shortcutId: null,
      additionalFlags: null,
      subText: _getSubText(message.data),
      tag: message.data['tag']?.toString(),
      groupKey: message.data['group']?.toString(),
      setAsGroupSummary: message.data['groupSummary'] == 'true',
      groupAlertBehavior: GroupAlertBehavior.all,
      icon: '@mipmap/ic_launcher',
      largeIcon: message.data['largeIcon'] != null
          ? DrawableResourceAndroidBitmap(message.data['largeIcon'])
          : null,
      styleInformation: _getNotificationStyle(message),
    );

    // iOS notification details
    const DarwinNotificationDetails iosDetails = DarwinNotificationDetails(
      presentAlert: true,
      presentBadge: true,
      presentSound: true,
      sound: null,
      badgeNumber: null,
      attachments: null,
      subtitle: null,
      threadIdentifier: null,
      presentBanner: true,
      presentList: true,
      interruptionLevel: InterruptionLevel.active,
    );

    NotificationDetails notificationDetails = NotificationDetails(
      android: androidDetails,
      iOS: iosDetails,
    );

    // Show the notification
    await _flutterLocalNotificationsPlugin.show(
      message.hashCode,
      notification.title,
      notification.body,
      notificationDetails,
      payload: payload,
    );
  }

  // Get notification style based on message data
  StyleInformation? _getNotificationStyle(RemoteMessage message) {
    final data = message.data;
    final String? style = data['style']?.toString();

    switch (style) {
      case 'big_text':
        return BigTextStyleInformation(
          data['big_text'] ?? message.notification?.body ?? '',
          htmlFormatBigText: true,
          contentTitle: message.notification?.title,
          htmlFormatContentTitle: true,
          summaryText: data['summary_text'],
          htmlFormatSummaryText: true,
        );
      case 'big_picture':
        return BigPictureStyleInformation(
          DrawableResourceAndroidBitmap(data['big_picture'] ?? ''),
          largeIcon: data['large_icon'] != null
              ? DrawableResourceAndroidBitmap(data['large_icon'])
              : null,
          contentTitle: message.notification?.title,
          htmlFormatContentTitle: true,
          summaryText: data['summary_text'],
          htmlFormatSummaryText: true,
        );
      case 'inbox':
        List<String> lines = [];
        if (data['inbox_lines'] != null) {
          lines = List<String>.from(jsonDecode(data['inbox_lines']));
        }
        return InboxStyleInformation(
          lines,
          htmlFormatLines: true,
          contentTitle: message.notification?.title,
          htmlFormatContentTitle: true,
          summaryText: data['summary_text'],
          htmlFormatSummaryText: true,
        );
      case 'messaging':
        List<Message> messages = [];
        if (data['messages'] != null) {
          final messageList = jsonDecode(data['messages']) as List;
          messages = messageList
              .map((msg) => Message(
                    msg['text'],
                    DateTime.fromMillisecondsSinceEpoch(msg['timestamp']),
                    Person(
                      name: msg['person_name'],
                      key: msg['person_key'],
                      uri: msg['person_uri'],
                      // icon: msg['person_icon'] != null
                      //     ? DrawableResourceAndroidBitmap(msg['person_icon'])
                      //     : null,
                    ),
                  ))
              .toList();
        }
        return MessagingStyleInformation(
          Person(
            name: data['user_name'] ?? 'You',
            key: data['user_key'] ?? 'user',
          ),
          messages: messages,
          groupConversation: data['group_conversation'] == 'true',
          conversationTitle: data['conversation_title'],
          htmlFormatContent: true,
          htmlFormatTitle: true,
        );
      default:
        return null;
    }
  }

  // Helper methods for channel management
  String _getChannelId(Map<String, dynamic> data) {
    final String? priority = data['priority']?.toString();
    final String? type = data['type']?.toString();

    if (priority == 'high') return _highPriorityChannelId;
    if (type == 'message') return _messageChannelId;
    return _defaultChannelId;
  }

  String _getChannelName(String channelId) {
    switch (channelId) {
      case _highPriorityChannelId:
        return 'High Priority Notifications';
      case _messageChannelId:
        return 'Message Notifications';
      default:
        return 'Default Notifications';
    }
  }

  String _getChannelDescription(String channelId) {
    switch (channelId) {
      case _highPriorityChannelId:
        return 'High priority notifications for important updates';
      case _messageChannelId:
        return 'Notifications for new messages';
      default:
        return 'Default notification channel';
    }
  }

  Importance _getImportance(String channelId) {
    switch (channelId) {
      case _highPriorityChannelId:
        return Importance.high;
      case _messageChannelId:
        return Importance.high;
      default:
        return Importance.defaultImportance;
    }
  }

  String? _getSubText(Map<String, dynamic> data) {
    return data['sub_text']?.toString();
  }

  // Request notification permissions
  Future<bool> requestNotificationPermission() async {
    final NotificationSettings settings = await _messaging.requestPermission(
      alert: true,
      announcement: false,
      badge: true,
      carPlay: false,
      criticalAlert: false,
      provisional: false,
      sound: true,
    );

    bool isGranted =
        settings.authorizationStatus == AuthorizationStatus.authorized;

    if (kDebugMode) {
      print('Notification permission: ${settings.authorizationStatus}');
    }

    return isGranted;
  }

  // Get device token
  Future<String?> getDeviceToken() async {
    try {
      final String? token = await _messaging.getToken();
      if (kDebugMode) {
        print('FCM Token: $token');
      }
      return token;
    } catch (e) {
      if (kDebugMode) {
        print('Error getting FCM token: $e');
      }
      return null;
    }
  }

  // Handle token refresh
  void _handleTokenRefresh(String token) {
    if (kDebugMode) {
      print('FCM Token refreshed: $token');
    }
    // Here you can send the new token to your server
    _sendTokenToServer(token);
  }

  // Send token to server (implement this method based on your backend)
  Future<void> _sendTokenToServer(String token) async {
    // Implement your server communication here
    // Example:
    // await ApiService.updateFCMToken(token);
  }

  // Setup initial message handling for app launch
  Future<void> setupInitialMessage() async {
    final RemoteMessage? initialMessage = await _messaging.getInitialMessage();
    if (initialMessage != null) {
      if (kDebugMode) {
        print('App opened from notification: ${initialMessage.data}');
      }
      NotificationNavigation.navigationBasedOnNotificationData(
          initialMessage.data,
          navigatorKey: navigatorKey);
    }
  }

  // Set foreground notification presentation options for iOS
  Future<void> _setForegroundNotificationPresentationOptions() async {
    await _messaging.setForegroundNotificationPresentationOptions(
      alert: true,
      badge: true,
      sound: true,
    );
  }

  // Cancel a specific notification
  Future<void> cancelNotification(int id) async {
    await _flutterLocalNotificationsPlugin.cancel(id);
  }

  // Cancel all notifications
  Future<void> cancelAllNotifications() async {
    await _flutterLocalNotificationsPlugin.cancelAll();
  }

  // Schedule a local notification
  Future<void> scheduleNotification({
    required int id,
    required String title,
    required String body,
    required DateTime scheduledDate,
    String? payload,
    String channelId = _defaultChannelId,
  }) async {
    // Convert DateTime to TZDateTime
    final tz.TZDateTime scheduledTZDate = tz.TZDateTime.from(
      scheduledDate,
      tz.local,
    );

    await _flutterLocalNotificationsPlugin.zonedSchedule(
      id,
      title,
      body,
      scheduledTZDate,
      NotificationDetails(
        android: AndroidNotificationDetails(
          channelId,
          _getChannelName(channelId),
          channelDescription: _getChannelDescription(channelId),
          importance: _getImportance(channelId),
          priority: Priority.high,
        ),
        iOS: const DarwinNotificationDetails(
          presentAlert: true,
          presentBadge: true,
          presentSound: true,
        ),
      ),
      payload: payload,
      androidScheduleMode: AndroidScheduleMode.exactAllowWhileIdle,
      uiLocalNotificationDateInterpretation:
          UILocalNotificationDateInterpretation.absoluteTime,
    );
  }

  // Schedule notification with specific timezone
  Future<void> scheduleNotificationWithTimezone({
    required int id,
    required String title,
    required String body,
    required DateTime scheduledDate,
    String? payload,
    String channelId = _defaultChannelId,
    String timezoneName = 'UTC',
  }) async {
    // Convert DateTime to TZDateTime with specific timezone
    final tz.Location location = tz.getLocation(timezoneName);
    final tz.TZDateTime scheduledTZDate = tz.TZDateTime.from(
      scheduledDate,
      location,
    );

    await _flutterLocalNotificationsPlugin.zonedSchedule(
      id,
      title,
      body,
      scheduledTZDate,
      NotificationDetails(
        android: AndroidNotificationDetails(
          channelId,
          _getChannelName(channelId),
          channelDescription: _getChannelDescription(channelId),
          importance: _getImportance(channelId),
          priority: Priority.high,
        ),
        iOS: const DarwinNotificationDetails(
          presentAlert: true,
          presentBadge: true,
          presentSound: true,
        ),
      ),
      payload: payload,
      androidScheduleMode: AndroidScheduleMode.exactAllowWhileIdle,
      uiLocalNotificationDateInterpretation:
          UILocalNotificationDateInterpretation.absoluteTime,
    );
  }

  // Schedule repeating notification
  Future<void> scheduleRepeatingNotification({
    required int id,
    required String title,
    required String body,
    required RepeatInterval repeatInterval,
    String? payload,
    String channelId = _defaultChannelId,
  }) async {
    await _flutterLocalNotificationsPlugin.periodicallyShow(
      id,
      title,
      body,
      repeatInterval,
      NotificationDetails(
        android: AndroidNotificationDetails(
          channelId,
          _getChannelName(channelId),
          channelDescription: _getChannelDescription(channelId),
          importance: _getImportance(channelId),
          priority: Priority.high,
        ),
        iOS: const DarwinNotificationDetails(
          presentAlert: true,
          presentBadge: true,
          presentSound: true,
        ),
      ),
      payload: payload,
      androidScheduleMode: AndroidScheduleMode.exactAllowWhileIdle,
    );
  }

  // Get pending notifications
  Future<List<PendingNotificationRequest>> getPendingNotifications() async {
    return await _flutterLocalNotificationsPlugin.pendingNotificationRequests();
  }
}

// // ignore_for_file: use_build_context_synchronously

// import 'dart:io';

// import 'package:firebase_messaging/firebase_messaging.dart';
// import 'package:flutter/foundation.dart';
// import 'package:flutter/material.dart';
// import 'package:flutter_local_notifications/flutter_local_notifications.dart';

// class NotificationServices {
//   //initialising firebase message plugin
//   FirebaseMessaging messaging = FirebaseMessaging.instance;

//   //initialising firebase message plugin
//   final FlutterLocalNotificationsPlugin _flutterLocalNotificationsPlugin =
//       FlutterLocalNotificationsPlugin();

//   //function to initialise flutter local notification plugin to show notifications for android when app is active
//   void initLocalNotifications(
//       BuildContext context, RemoteMessage message) async {
//     var androidInitializationSettings =
//         const AndroidInitializationSettings('@mipmap/ic_launcher');
//     var iosInitializationSettings = const DarwinInitializationSettings();

//     var initializationSetting = InitializationSettings(
//         android: androidInitializationSettings, iOS: iosInitializationSettings);

//     await _flutterLocalNotificationsPlugin.initialize(initializationSetting,
//         onDidReceiveNotificationResponse: (payload) {
//       // handle interaction when app is active for android
//       handleMessage(context, message);
//     });
//   }

//   void firebaseInit(BuildContext context) {
//     FirebaseMessaging.onMessage.listen((message) {
//       RemoteNotification? notification = message.notification;
//       // AndroidNotification? android = message.notification!.android;

//       // if (kDebugMode) {
//         print("notifications title:${notification!.title}");
//         print("notifications body:${notification.body}");
//         // print('count:${android!.count}');
//         print('notifications data:${message.data.toString()}');
//       // }

//       if (Platform.isIOS) {
//         forgroundMessage();
//       }

//       if (Platform.isAndroid) {
//         print("in platform checking..====");
//         initLocalNotifications(context, message);
//         showNotification(message);
//       }
//     });
//   }

//   void requestNotificationPermission() async {
//     NotificationSettings settings = await messaging.requestPermission(
//       alert: true,
//       announcement: true,
//       badge: true,
//       carPlay: true,
//       criticalAlert: true,
//       provisional: true,
//       sound: true,
//     );

//     if (settings.authorizationStatus == AuthorizationStatus.authorized) {
//       if (kDebugMode) {
//         print('user granted permission');
//       }
//     } else if (settings.authorizationStatus ==
//         AuthorizationStatus.provisional) {
//       if (kDebugMode) {
//         print('user granted provisional permission');
//       }
//     } else {
//       //appsetting.AppSettings.openNotificationSettings();
//       if (kDebugMode) {
//         print('user denied permission');
//       }
//     }
//   }

//   // function to show visible notification when app is active
//   Future<void> showNotification(RemoteMessage message) async {
//     print("in show notification start..====");
//     AndroidNotificationChannel channel = AndroidNotificationChannel(
//       message.notification!.android!.channelId.toString(),
//       message.notification!.android!.channelId.toString(),
//       importance: Importance.max,
//       showBadge: true,
//       playSound: true,
//       // sound: const RawResourceAndroidNotificationSound('jetsons_doorbell')
//     );

//     AndroidNotificationDetails androidNotificationDetails =
//         AndroidNotificationDetails(
//             channel.id.toString(), channel.name.toString(),
//             channelDescription: 'your channel description',
//             importance: Importance.high,
//             priority: Priority.high,
//             playSound: true,
//             ticker: 'ticker',
//             sound: channel.sound
//             //     sound: RawResourceAndroidNotificationSound('jetsons_doorbell')
//             //  icon: largeIconPath
//             );

//     const DarwinNotificationDetails darwinNotificationDetails =
//         DarwinNotificationDetails(
//             presentAlert: true, presentBadge: true, presentSound: true);

//     NotificationDetails notificationDetails = NotificationDetails(
//         android: androidNotificationDetails, iOS: darwinNotificationDetails);

//     Future.delayed(Duration.zero, () {
//       print("in delay show.====");
//       _flutterLocalNotificationsPlugin.show(
//         0,
//         message.notification!.title.toString(),
//         message.notification!.body.toString(),
//         notificationDetails,
//       );
//     });
//   }

//   //function to get device token on which we will send the notifications
//   Future<String> getDeviceToken() async {
//     String? token = await messaging.getToken();
//     return token!;
//   }

//   void isTokenRefresh() async {
//     messaging.onTokenRefresh.listen((event) {
//       event.toString();
//       if (kDebugMode) {
//         print('refresh');
//       }
//     });
//   }

//   //handle tap on notification when app is in background or terminated
//   Future<void> setupInteractMessage(BuildContext context) async {
//     // when app is terminated
//     RemoteMessage? initialMessage =
//         await FirebaseMessaging.instance.getInitialMessage();

//     if (initialMessage != null) {
//       handleMessage(context, initialMessage);
//     }

//     //when app ins background
//     FirebaseMessaging.onMessageOpenedApp.listen((event) {
//       handleMessage(context, event);
//     });
//   }

//   void handleMessage(BuildContext context, RemoteMessage message) {
//     print('handle ===== notification message');
//     // if(message.data['type'] =='msj'){
//     //   Navigator.push(context,
//     //       MaterialPageRoute(builder: (context) => MessageScreen(
//     //         id: message.data['id'] ,
//     //       )));
//     // }
//   }

//   Future forgroundMessage() async {
//     await FirebaseMessaging.instance
//         .setForegroundNotificationPresentationOptions(
//       alert: true,
//       badge: true,
//       sound: true,
//     );
//   }
// }
