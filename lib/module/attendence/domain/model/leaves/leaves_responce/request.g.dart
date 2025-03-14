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
      cancelledDates: (json['cancelled_dates'] as List<dynamic>?)
          ?.map((e) => e as String)
          .toList(),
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
      rejectedByUserName: json['rejected_by_user_name'] as String?,
      rejectedByUserProfilePicture:
          json['rejected_by_user_profile_picture'] as String?,
      approvedByUserProfilePicture:
          json['approved_by_user_profile_picture'] as String?,
      approvedByUserName: json['approved_by_user_name'] as String?,
      approvedByEmployeeId: json['approved_by_employee_id'] as String?,
      approvedByUserId: json['approved_by_user_id'] as String?,
      rejectedByEmployeeId: json['rejected_by_employee_id'] as String?,
      rejectedByUserId: json['rejected_by_user_id'] as String?,
      rejectedReason: json['rejected_reason'] as String?,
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
      'cancelled_dates': instance.cancelledDates,
      'from_date': instance.fromDate,
      'custom_dates': instance.customDates,
      'to_date': instance.toDate,
      'name': instance.name,
      'profile_picture': instance.profilePicture,
      'attachments': instance.attachments,
      'rejected_by_user_name': instance.rejectedByUserName,
      'rejected_by_user_profile_picture': instance.rejectedByUserProfilePicture,
      'approved_by_user_profile_picture': instance.approvedByUserProfilePicture,
      'approved_by_user_name': instance.approvedByUserName,
      'approved_by_employee_id': instance.approvedByEmployeeId,
      'approved_by_user_id': instance.approvedByUserId,
      'rejected_by_employee_id': instance.rejectedByEmployeeId,
      'rejected_by_user_id': instance.rejectedByUserId,
      'rejected_reason': instance.rejectedReason,
    };
