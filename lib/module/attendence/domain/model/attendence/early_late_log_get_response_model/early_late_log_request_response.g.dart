// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'early_late_log_request_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

EarlyLateLogRequestResponse _$EarlyLateLogRequestResponseFromJson(
        Map<String, dynamic> json) =>
    EarlyLateLogRequestResponse(
      id: json['_id'] as String?,
      userId: json['user_id'] as String?,
      organizationId: json['organization_id'] as String?,
      employeeId: json['employee_id'] as String?,
      status: json['status'] as String?,
      date: json['date'] as String?,
      branchId: json['branch_id'] as String?,
      reason: json['reason'] as String?,
      name: json['name'] as String?,
      profilePicture: json['profile_picture'] as String?,
      logoutTime: json['logout_time'] as String?,
      timeDifference: json['time_difference'] as int?,
      earlyLogoutRequest: json['early_logout_request'] as bool?,
      expectedLogoutTime: json['expected_logout_time'] as String?,
      loginTime: json['login_time'] as String?,
      lateLoginRequest: json['late_login_request'] as bool?,
      expectedLoginTime: json['expected_login_time'] as String?,
    );

Map<String, dynamic> _$EarlyLateLogRequestResponseToJson(
        EarlyLateLogRequestResponse instance) =>
    <String, dynamic>{
      '_id': instance.id,
      'user_id': instance.userId,
      'organization_id': instance.organizationId,
      'employee_id': instance.employeeId,
      'status': instance.status,
      'date': instance.date,
      'branch_id': instance.branchId,
      'reason': instance.reason,
      'name': instance.name,
      'profile_picture': instance.profilePicture,
      'logout_time': instance.logoutTime,
      'time_difference': instance.timeDifference,
      'early_logout_request': instance.earlyLogoutRequest,
      'expected_logout_time': instance.expectedLogoutTime,
      'login_time': instance.loginTime,
      'late_login_request': instance.lateLoginRequest,
      'expected_login_time': instance.expectedLoginTime,
    };
