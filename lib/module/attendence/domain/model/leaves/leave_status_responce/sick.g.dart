// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'sick.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

Sick _$SickFromJson(Map<String, dynamic> json) => Sick(
      taken: json['taken'] as int?,
      available: json['available'] as int?,
    );

Map<String, dynamic> _$SickToJson(Sick instance) => <String, dynamic>{
      'taken': instance.taken,
      'available': instance.available,
    };
