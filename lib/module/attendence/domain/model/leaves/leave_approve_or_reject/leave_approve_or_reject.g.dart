// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'leave_approve_or_reject.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

LeaveApproveOrReject _$LeaveApproveOrRejectFromJson(
        Map<String, dynamic> json) =>
    LeaveApproveOrReject(
      requestId: json['request_id'] as String?,
      status: json['status'] as String?,
      rejectedReason: json['rejected_reason'] as String?,
    );

Map<String, dynamic> _$LeaveApproveOrRejectToJson(
        LeaveApproveOrReject instance) =>
    <String, dynamic>{
      'request_id': instance.requestId,
      'status': instance.status,
      'rejected_reason': instance.rejectedReason,
    };
