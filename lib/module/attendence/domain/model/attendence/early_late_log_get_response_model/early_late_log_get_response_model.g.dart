// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'early_late_log_get_response_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

EarlyLateLogGetResponseModel _$EarlyLateLogGetResponseModelFromJson(
        Map<String, dynamic> json) =>
    EarlyLateLogGetResponseModel(
      requests: (json['requests'] as List<dynamic>?)
          ?.map((e) =>
              EarlyLateLogRequestResponse.fromJson(e as Map<String, dynamic>))
          .toList(),
      pagination: json['pagination'] == null
          ? null
          : Pagination.fromJson(json['pagination'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$EarlyLateLogGetResponseModelToJson(
        EarlyLateLogGetResponseModel instance) =>
    <String, dynamic>{
      'requests': instance.requests,
      'pagination': instance.pagination,
    };
