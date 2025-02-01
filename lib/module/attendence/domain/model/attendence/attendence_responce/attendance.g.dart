// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'attendance.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

Attendance _$AttendanceFromJson(Map<String, dynamic> json) => Attendance(
      id: json['_id'] as String?,
      userId: json['user_id'] as String?,
      employeeId: json['employee_id'] as String?,
      logoutTime: json['logout_time'] as String?,
      loginTime: json['login_time'] as String?,
      loginLocation: (json['login_location'] as List<dynamic>?)
          ?.map((e) => (e as num).toDouble())
          .toList(),
      logoutLocation: (json['logout_location'] as List<dynamic>?)
          ?.map((e) => (e as num).toDouble())
          .toList(),
      date: json['date'] as String?,
      expectedLogoutTime: json['expected_logout_time'] as String?,
      expectedLoginTime: json['expected_login_time'] as String?,
      expectedLoginLocation: (json['expected_login_location'] as List<dynamic>?)
          ?.map((e) => e as String)
          .toList(),
      expectedWorkMode: json['expected_work_mode'] as String?,
      isPresent: json['is_present'] as bool?,
      branchId: json['branch_id'] as String?,
      lateLoginRequestId: json['late_login_request_id'] as String?,
      breaks: (json['breaks'] as List<dynamic>?)
          ?.map((e) => Break.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$AttendanceToJson(Attendance instance) =>
    <String, dynamic>{
      '_id': instance.id,
      'user_id': instance.userId,
      'employee_id': instance.employeeId,
      'login_time': instance.loginTime,
      'login_location': instance.loginLocation,
      'date': instance.date,
      'expected_login_time': instance.expectedLoginTime,
      'expected_login_location': instance.expectedLoginLocation,
      'expected_work_mode': instance.expectedWorkMode,
      'is_present': instance.isPresent,
      'branch_id': instance.branchId,
      'late_login_request_id': instance.lateLoginRequestId,
      'breaks': instance.breaks,
    };
