// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'own_pelt_and_pell_details.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

OwnPeltAndPellDetails _$OwnPeltAndPellDetailsFromJson(
        Map<String, dynamic> json) =>
    OwnPeltAndPellDetails(
      data: (json['data'] as List<dynamic>?)
          ?.map((e) => PeltAndPellDetails.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$OwnPeltAndPellDetailsToJson(
        OwnPeltAndPellDetails instance) =>
    <String, dynamic>{
      'data': instance.data,
    };
