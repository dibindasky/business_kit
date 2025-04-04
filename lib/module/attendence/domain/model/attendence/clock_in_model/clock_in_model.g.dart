// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'clock_in_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ClockInModel _$ClockInModelFromJson(Map<String, dynamic> json) => ClockInModel(
      loginLocation: (json['login_location'] as List<dynamic>?)
          ?.map((e) => e as String)
          .toList(),
      locationString: json['location_string'] as String?,
      selectedWorkMode: json['selected_work_mode'] as String?,
      lateLoginReason: json['late_login_reason'] as String?,
    );

Map<String, dynamic> _$ClockInModelToJson(ClockInModel instance) =>
    <String, dynamic>{
      'login_location': instance.loginLocation,
      'location_string': instance.locationString,
      'selected_work_mode': instance.selectedWorkMode,
      'late_login_reason': instance.lateLoginReason,
    };
