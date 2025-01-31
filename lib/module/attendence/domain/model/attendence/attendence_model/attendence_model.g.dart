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
    );

Map<String, dynamic> _$AttendenceModelToJson(AttendenceModel instance) =>
    <String, dynamic>{
      'employee_id': instance.employeeId,
      'from_date': instance.fromDate,
      'to_date': instance.toDate,
    };
