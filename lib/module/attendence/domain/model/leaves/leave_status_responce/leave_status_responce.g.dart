// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'leave_status_responce.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

LeaveStatusResponce _$LeaveStatusResponceFromJson(Map<String, dynamic> json) =>
    LeaveStatusResponce(
      leaveStats: json['leave_stats'] == null
          ? null
          : LeaveStats.fromJson(json['leave_stats'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$LeaveStatusResponceToJson(
        LeaveStatusResponce instance) =>
    <String, dynamic>{
      'leave_stats': instance.leaveStats,
    };
