// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'leave_stats.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

LeaveStats _$LeaveStatsFromJson(Map<String, dynamic> json) => LeaveStats(
      casual: json['casual'] == null
          ? null
          : Casual.fromJson(json['casual'] as Map<String, dynamic>),
      sick: json['sick'] == null
          ? null
          : Sick.fromJson(json['sick'] as Map<String, dynamic>),
      emergency: json['emergency'] == null
          ? null
          : Emergency.fromJson(json['emergency'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$LeaveStatsToJson(LeaveStats instance) =>
    <String, dynamic>{
      'casual': instance.casual,
      'sick': instance.sick,
      'emergency': instance.emergency,
    };
