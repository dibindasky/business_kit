// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'datum.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

PeltAndPellDetails _$DatumFromJson(Map<String, dynamic> json) =>
    PeltAndPellDetails(
      id: json['_id'] as String?,
      availablePellAndPelt: json['available_pell_and_pelt'] == null
          ? null
          : AvailablePellAndPelt.fromJson(
              json['available_pell_and_pelt'] as Map<String, dynamic>),
      temporayDetails: json['temporay_details'] as bool?,
    );

Map<String, dynamic> _$DatumToJson(PeltAndPellDetails instance) =>
    <String, dynamic>{
      '_id': instance.id,
      'available_pell_and_pelt': instance.availablePellAndPelt,
      'temporay_details': instance.temporayDetails,
    };
