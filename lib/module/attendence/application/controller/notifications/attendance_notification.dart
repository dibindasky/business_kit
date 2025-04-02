import 'dart:convert';
import 'dart:developer';

import 'package:bizkit/core/api_endpoints/socket_endpoints.dart';
import 'package:bizkit/module/attendence/domain/model/attendence/attendance_notification/attendance_notification.dart';
import 'package:bizkit/packages/sound/just_audio.dart';
import 'package:bizkit/service/secure_storage/flutter_secure_storage.dart';
import 'package:bizkit/service/web_socket_service/web_socket_service.dart';
import 'package:get/get.dart';

class AttendanceNotificationController extends GetxController {
  @override
  void onInit() {
    connectChannel();
    super.onInit();
  }

  late WebSocketService webSocketService;

  String error = '';

  // Notification viewd
  RxBool viewed = false.obs;

  RxList<AttendanceNotification> attendanceNotifications =
      <AttendanceNotification>[].obs;

  final AudioPlayerHandler audioPlayerHandler = AudioPlayerHandler();

  // Connect channel
  void connectChannel() async {
    try {
      // Retrieve the access token from secure storage
      final token = await SecureStorage.getToken();
      final accessToken = token.accessToken ?? '';

      attendanceNotifications.value = [];
      webSocketService =
          WebSocketService(SocketEndpoints.attendanceNotification);

      webSocketService.connect(
        headers: {'Authorization': 'Bearer $accessToken'},
        listener: (event) {
          log('Attendance NOTIFICATIONS ====> $event',
              name: ' Attendance NOTIFICATIONS');

          final decodedData =
              jsonDecode((event as String?) ?? '') as Map<String, dynamic>;

          if (decodedData.containsKey('notifications')) {
            final list = (decodedData['notifications'] as List<dynamic>?) ?? [];
            attendanceNotifications.value = List.generate(
                list.length,
                (index) => AttendanceNotification.fromJson(
                    (list[index] as Map<String, dynamic>?) ?? {}));
            // for (var notification
            //     in (decodedData['notifications'] as List<dynamic>?) ?? []) {
            //   final index = attendanceNotifications.indexWhere(
            //     (value) => value.id == notification['_id'] as String?,
            //   );

            //   final attendanceNotification = AttendanceNotification.fromJson(
            //       (notification as Map<String, dynamic>?) ?? {});

            //   if (index == -1) {
            //     attendanceNotifications.add(attendanceNotification);
            //     viewed.value = true;
            //   } else {
            //     attendanceNotifications[index] = attendanceNotification;
            //   }
            // }
          } else if (decodedData['type'] == 'attendance_notification') {
            final message =
                decodedData['message'] ?? 'You have a new notification.';

            audioPlayerHandler.showNotificationWithSound(message);
          }
        },
        onErrors: (error) {
          log('Connection error: $error', name: 'attendance notification');
          error = 'Connection error: $error';
        },
        onDones: () {
          if (webSocketService.channel?.closeCode != null) {
            log('Connection closed with code: ${webSocketService.channel?.closeCode}',
                name: 'attendance notification');
            error =
                'Connection closed with code: ${webSocketService.channel?.closeCode}';
          }
        },
      );

      log('Attendacne NOTIFICATIONS CONNECTED ====> ',
          name: ' Attendance NOTIFICATIONS');
    } catch (e) {
      log('Failed to connect $e', name: 'attendance notification');
      error = 'Failed to connect $e';
    }
  }

  clearNotification(List<String?> ids) {
    final data = {
      "message_type": "mark_notification_as_read",
      "notification_ids": ids,
    };
    addMessageToChannel(data: data);
    for (var id in ids) {
      attendanceNotifications.removeWhere((value) => value.id == id);
    }
  }

  void addMessageToChannel({required Map<String, dynamic> data}) async {
    try {
      log('add message -> ${data.toString()}');
      webSocketService.sendMessage(jsonEncode(data));
      log('addmessage successfully');
    } catch (e) {
      log('message sending error $e');
      rethrow;
    }
  }

  void closeConnection() {
    try {
      webSocketService.disconnect();
    } catch (e) {
      log('Channel close error : $e', name: 'attendance notification');
    }
  }

  @override
  InternalFinalCallback<void> get onDelete {
    closeConnection();
    return super.onDelete;
  }
}
