// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'leave_request_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

LeaveRequestModel _$LeaveRequestModelFromJson(Map<String, dynamic> json) =>
    LeaveRequestModel(
      fromDate: json['from_date'] as String?,
      toDate: json['to_date'] as String?,
      reason: json['reason'] as String?,
      customDates: (json['custom_dates'] as List<dynamic>?)
          ?.map((e) => e as String)
          .toList(),
      leaveCategory: json['leave_category'] as String?,
      attachements: (json['attachements'] as List<dynamic>?)
          ?.map((e) => e as String)
          .toList(),
    );

// Map<String, dynamic> _$LeaveRequestModelToJson(LeaveRequestModel instance) =>
//     <String, dynamic>{
//       'from_date': instance.fromDate,
//       'to_date': instance.toDate,
//       'reason': instance.reason,
//       'custom_dates': instance.customDates,
//       'leave_category': instance.leaveCategory,
//       'attachement': instance.attachement,
//     };
