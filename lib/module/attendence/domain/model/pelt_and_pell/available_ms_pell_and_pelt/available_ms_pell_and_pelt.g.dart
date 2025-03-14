// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'available_ms_pell_and_pelt.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

AvailableMsPellAndPelt _$AvailableMsPellAndPeltFromJson(
        Map<String, dynamic> json) =>
    AvailableMsPellAndPelt(
      id: json['_id'] as String?,
      branchId: json['branch_id'] as String?,
      availablePellAndPelt: (json['available_pell_and_pelt'] as List<dynamic>?)
          ?.map((e) => AvailablePellAndPelt.fromJson(e as Map<String, dynamic>))
          .toList(),
      bufferDistance: json['buffer_distance'] as String?,
      branchName: json['branch_name'] as String?,
      branchLocation: json['branch_location'] as String?,
    );

Map<String, dynamic> _$AvailableMsPellAndPeltToJson(
        AvailableMsPellAndPelt instance) =>
    <String, dynamic>{
      '_id': instance.id,
      'branch_id': instance.branchId,
      'available_pell_and_pelt': instance.availablePellAndPelt,
      'buffer_distance': instance.bufferDistance,
      'branch_name': instance.branchName,
      'branch_location': instance.branchLocation,
    };
