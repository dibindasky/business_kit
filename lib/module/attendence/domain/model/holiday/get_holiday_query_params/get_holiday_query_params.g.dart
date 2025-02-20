// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'get_holiday_query_params.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

GetHolidayQueryParams _$GetHolidayQueryParamsFromJson(
        Map<String, dynamic> json) =>
    GetHolidayQueryParams(
      startDate: json['start_date'] as String?,
      endDate: json['end_date'] as String?,
    );

Map<String, dynamic> _$GetHolidayQueryParamsToJson(
        GetHolidayQueryParams instance) =>
    <String, dynamic>{
      'start_date': instance.startDate,
      'end_date': instance.endDate,
    };
