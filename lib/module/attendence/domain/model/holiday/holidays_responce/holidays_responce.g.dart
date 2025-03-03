// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'holidays_responce.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

HolidaysResponce _$HolidaysResponceFromJson(Map<String, dynamic> json) =>
    HolidaysResponce(
      holidays: (json['holidays'] as List<dynamic>?)
          ?.map((e) => Holiday.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$HolidaysResponceToJson(HolidaysResponce instance) =>
    <String, dynamic>{
      'holidays': instance.holidays,
    };
