// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'leave_request_success_responce.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

LeaveRequestSuccessResponce _$LeaveRequestSuccessResponceFromJson(
        Map<String, dynamic> json) =>
    LeaveRequestSuccessResponce(
      message: json['message'] as String?,
      requestId: json['request_id'] as String?,
    );

Map<String, dynamic> _$LeaveRequestSuccessResponceToJson(
        LeaveRequestSuccessResponce instance) =>
    <String, dynamic>{
      'message': instance.message,
      'request_id': instance.requestId,
    };
