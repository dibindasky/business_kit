// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'pell_and_pelt_request.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

PellAndPeltRequest _$PellAndPeltRequestFromJson(Map<String, dynamic> json) =>
    PellAndPeltRequest(
      loginTime: json['login_time'] as String?,
      logoutTime: json['logout_time'] as String?,
      bufferTime: json['buffer_time'] as String?,
      workMode: json['work_mode'] as String?,
      fromDate: json['from_date'] as String?,
      toDate: json['to_date'] as String?,
      reason: json['reason'] as String?,
    );

Map<String, dynamic> _$PellAndPeltRequestToJson(PellAndPeltRequest instance) =>
    <String, dynamic>{
      'login_time': instance.loginTime,
      'logout_time': instance.logoutTime,
      'buffer_time': instance.bufferTime,
      'work_mode': instance.workMode,
      'from_date': instance.fromDate,
      'to_date': instance.toDate,
      'reason': instance.reason,
    };
