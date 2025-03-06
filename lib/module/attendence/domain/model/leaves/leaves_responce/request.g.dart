// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'request.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

Request _$RequestFromJson(Map<String, dynamic> json) => Request(
      id: json['_id'] as String?,
      userId: json['user_id'] as String?,
      employeeId: json['employee_id'] as String?,
      branchId: json['branch_id'] as String?,
      reason: json['reason'] as String?,
      status: json['status'] as String?,
      leaveCategory: json['leave_category'] as String?,
      createdAt: json['created_at'] as String?,
      fromDate: json['from_date'] as String?,
      toDate: json['to_date'] as String?,
      customDates: (json['custom_dates'] as List<dynamic>?)
          ?.map((e) => e as String)
          .toList(),
      name: json['name'] as String?,
      profilePicture: json['profile_picture'] as String?,
      attachments: (json['attachments'] as List<dynamic>?)
          ?.map((e) => e as String)
          .toList(),
    );

Map<String, dynamic> _$RequestToJson(Request instance) => <String, dynamic>{
      '_id': instance.id,
      'user_id': instance.userId,
      'employee_id': instance.employeeId,
      'branch_id': instance.branchId,
      'reason': instance.reason,
      'status': instance.status,
      'leave_category': instance.leaveCategory,
      'created_at': instance.createdAt,
      'from_date': instance.fromDate,
      'custom_dates': instance.customDates,
      'to_date': instance.toDate,
      'name': instance.name,
      'profile_picture': instance.profilePicture,
      'attachments': instance.attachments,
    };
