// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'attendence_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

AttendenceModel _$AttendenceModelFromJson(Map<String, dynamic> json) =>
    AttendenceModel(
      employeeId: json['employee_id'] as String?,
      fromDate: json['from_date'] as String?,
      toDate: json['to_date'] as String?,
      page: json['page'] as int?,
      pageSize: json['page_size'] as int?,
      employeeIds: (json['employee_ids'] as List<dynamic>?)
          ?.map((e) => e.toString())
          .toList(),
    );

Map<String, dynamic> _$AttendenceModelToJson(AttendenceModel instance) =>
    <String, dynamic>{
      'employee_id': instance.employeeId,
      'from_date': instance.fromDate,
      'to_date': instance.toDate,
      'page': instance.page,
      'page_size': instance.pageSize,
      'employee_ids': instance.employeeIds,
    };
