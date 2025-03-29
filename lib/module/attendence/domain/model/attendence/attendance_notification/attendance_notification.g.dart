// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'attendance_notification.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

AttendanceNotification _$AttendanceNotificationFromJson(
        Map<String, dynamic> json) =>
    AttendanceNotification(
      id: json['_id'] as String?,
      userId: json['user_id'] as String?,
      title: json['title'] as String?,
      message: json['message'] as String?,
      isRead: json['is_read'] as bool?,
      createdAt: json['created_at'] as String?,
      notificationType: json['notification_type'] as String?,
      requestId: json['request_id'] as String?,
    );

Map<String, dynamic> _$AttendanceNotificationToJson(
        AttendanceNotification instance) =>
    <String, dynamic>{
      '_id': instance.id,
      'user_id': instance.userId,
      'title': instance.title,
      'message': instance.message,
      'is_read': instance.isRead,
      'created_at': instance.createdAt,
      'notification_type': instance.notificationType,
      'request_id': instance.requestId,
    };
