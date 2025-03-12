// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'admin_report_query.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

AdminReportQuery _$AdminReportQueryFromJson(Map<String, dynamic> json) =>
    AdminReportQuery(
      reportType: json['report_type'] as String?,
      caseId: json['case_id'] as String?,
      departmentId: json['department_id'] as String?,
    );

Map<String, dynamic> _$AdminReportQueryToJson(AdminReportQuery instance) =>
    <String, dynamic>{
      'report_type': instance.reportType,
      'case_id': instance.caseId,
      'department_id': instance.departmentId,
    };
