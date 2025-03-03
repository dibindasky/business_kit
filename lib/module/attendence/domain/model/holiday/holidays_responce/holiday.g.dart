// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'holiday.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

Holiday _$HolidayFromJson(Map<String, dynamic> json) => Holiday(
      date: json['date'] as String?,
      label:
          (json['label'] as List<dynamic>?)?.map((e) => e as String).toList(),
      description: json['description'],
    );

Map<String, dynamic> _$HolidayToJson(Holiday instance) => <String, dynamic>{
      'date': instance.date,
      'label': instance.label,
      'description': instance.description,
    };
