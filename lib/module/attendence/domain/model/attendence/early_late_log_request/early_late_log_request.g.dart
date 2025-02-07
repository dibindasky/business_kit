// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'early_late_log_request.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

EarlyLateLogRequest _$EarlyLateLogRequestFromJson(Map<String, dynamic> json) =>
    EarlyLateLogRequest(
      loginTime: json['login_time'] as String?,
      reason: json['reason'] as String?,
      date: json['date'] as String?,
      logoutTime: json['logout_time'] as String?,
    );

Map<String, dynamic> _$EarlyLateLogRequestToJson(
        EarlyLateLogRequest instance) =>
    <String, dynamic>{
      'login_time': instance.loginTime,
      'reason': instance.reason,
      'date': instance.date,
      'logout_time': instance.logoutTime,
    };
