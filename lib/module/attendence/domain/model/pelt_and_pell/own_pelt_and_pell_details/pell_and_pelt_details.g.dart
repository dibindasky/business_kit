// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'pell_and_pelt_details.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

PeltAndPellDetails _$PeltAndPellDetailsFromJson(Map<String, dynamic> json) =>
    PeltAndPellDetails(
      id: json['_id'] as String?,
      availablePellAndPelt: json['available_pell_and_pelt'] == null
          ? null
          : AvailablePellAndPelt.fromJson(
              json['available_pell_and_pelt'] as Map<String, dynamic>),
      temporayDetails: json['temporay_details'] as bool?,
      defaultDetails: json['default_details'] as bool?,
      requestedDetails: json['requested_details'] as bool?,
      availableWorkModes: json['available_work_modes'] != null
          ? (json['available_work_modes'] as List<dynamic>?)
              ?.map((e) => e as String)
              .toList()
          : null,
    );

Map<String, dynamic> _$PeltAndPellDetailsToJson(PeltAndPellDetails instance) =>
    <String, dynamic>{
      '_id': instance.id,
      'available_pell_and_pelt': instance.availablePellAndPelt,
      'temporay_details': instance.temporayDetails,
      'requested_details': instance.requestedDetails,
      'default_details': instance.defaultDetails,
      'available_work_modes': instance.availableWorkModes,
    };
