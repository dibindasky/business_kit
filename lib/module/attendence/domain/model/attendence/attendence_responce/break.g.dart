// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'break.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

Break _$BreakFromJson(Map<String, dynamic> json) => Break(
      id: json['_id'] as String?,
      breakOutTime: json['break_out_time'] as String?,
      label: json['label'] as String?,
      breakInTime: json['break_in_time'] as String?,
    );

Map<String, dynamic> _$BreakToJson(Break instance) => <String, dynamic>{
      '_id': instance.id,
      'break_out_time': instance.breakOutTime,
      'label': instance.label,
      'break_in_time': instance.breakInTime,
    };
