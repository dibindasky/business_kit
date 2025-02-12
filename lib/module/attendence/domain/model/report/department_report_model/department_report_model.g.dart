// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'department_report_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

DepartmentReportModel _$DepartmentReportModelFromJson(
        Map<String, dynamic> json) =>
    DepartmentReportModel(
      departments: (json['departments'] as List<dynamic>?)
          ?.map((e) => Department.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$DepartmentReportModelToJson(
        DepartmentReportModel instance) =>
    <String, dynamic>{
      'departments': instance.departments,
    };
