// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'clock_in_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ClockInModel _$ClockInModelFromJson(Map<String, dynamic> json) => ClockInModel(
      loginLocation: (json['login_location'] as List<dynamic>?)
          ?.map((e) => e as String)
          .toList(),
    );

Map<String, dynamic> _$ClockInModelToJson(ClockInModel instance) =>
    <String, dynamic>{
      'login_location': instance.loginLocation,
    };
