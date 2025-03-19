// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'pell_and_pelt_accept_or_reject.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

PellAndPeltAcceptOrReject _$PellAndPeltAcceptOrRejectFromJson(
        Map<String, dynamic> json) =>
    PellAndPeltAcceptOrReject(
      requestId: json['request_id'] as String?,
      status: json['status'] as String?,
      bufferTime: json['buffer_time'] as String?,
    );

Map<String, dynamic> _$PellAndPeltAcceptOrRejectToJson(
        PellAndPeltAcceptOrReject instance) =>
    <String, dynamic>{
      'request_id': instance.requestId,
      'status': instance.status,
      'buffer_time': instance.bufferTime,
    };
