// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'clock_out_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ClockOutModel _$ClockOutModelFromJson(Map<String, dynamic> json) =>
    ClockOutModel(
      logoutLocation: (json['logout_location'] as List<dynamic>?)
          ?.map((e) => e as String)
          .toList(),
    );

Map<String, dynamic> _$ClockOutModelToJson(ClockOutModel instance) =>
    <String, dynamic>{
      'logout_location': instance.logoutLocation,
    };
