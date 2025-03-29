import 'package:json_annotation/json_annotation.dart';

part 'attendance_notification.g.dart';

@JsonSerializable()
class AttendanceNotification {
  @JsonKey(name: '_id')
  String? id;
  @JsonKey(name: 'user_id')
  String? userId;
  String? title;
  String? message;
  @JsonKey(name: 'is_read')
  bool? isRead;
  @JsonKey(name: 'created_at')
  String? createdAt;
  @JsonKey(name: 'notification_type')
  String? notificationType;
  @JsonKey(name: 'request_id')
  String? requestId;

  AttendanceNotification({
    this.id,
    this.userId,
    this.title,
    this.message,
    this.isRead,
    this.createdAt,
    this.notificationType,
    this.requestId,
  });

  factory AttendanceNotification.fromJson(Map<String, dynamic> json) {
    return _$AttendanceNotificationFromJson(json);
  }

  Map<String, dynamic> toJson() => _$AttendanceNotificationToJson(this);

  AttendanceNotification copyWith({
    String? id,
    String? userId,
    String? title,
    String? message,
    bool? isRead,
    String? createdAt,
    String? notificationType,
    String? requestId,
  }) {
    return AttendanceNotification(
      id: id ?? this.id,
      userId: userId ?? this.userId,
      title: title ?? this.title,
      message: message ?? this.message,
      isRead: isRead ?? this.isRead,
      createdAt: createdAt ?? this.createdAt,
      notificationType: notificationType ?? this.notificationType,
      requestId: requestId ?? this.requestId,
    );
  }
}
