// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'emergency.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

Emergency _$EmergencyFromJson(Map<String, dynamic> json) => Emergency(
      taken: json['taken'] as int?,
      available: json['available'] as int?,
    );

Map<String, dynamic> _$EmergencyToJson(Emergency instance) => <String, dynamic>{
      'taken': instance.taken,
      'available': instance.available,
    };
