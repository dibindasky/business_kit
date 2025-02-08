// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'leaves_responce.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

LeavesResponce _$LeavesResponceFromJson(Map<String, dynamic> json) =>
    LeavesResponce(
      requests: (json['requests'] as List<dynamic>?)
          ?.map((e) => Request.fromJson(e as Map<String, dynamic>))
          .toList(),
      pagination: json['pagination'] == null
          ? null
          : Pagination.fromJson(json['pagination'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$LeavesResponceToJson(LeavesResponce instance) =>
    <String, dynamic>{
      'requests': instance.requests,
      'pagination': instance.pagination,
    };
