// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'leave_cancel_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

LeaveCancelModel _$LeaveCancelModelFromJson(Map<String, dynamic> json) =>
    LeaveCancelModel(
      requestId: json['request_id'] as String?,
      cancelledDates: (json['cancelled_dates'] as List<dynamic>?)
          ?.map((e) => e as String)
          .toList(),
    );

Map<String, dynamic> _$LeaveCancelModelToJson(LeaveCancelModel instance) =>
    <String, dynamic>{
      'request_id': instance.requestId,
      'cancelled_dates': instance.cancelledDates,
    };
