// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'create_report.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

CreateReport _$CreateReportFromJson(Map<String, dynamic> json) => CreateReport(
      departmentId: json['department_id'] as String?,
      reportAbout: json['report_about'] as String?,
      reportOrSolution: json['report_or_solution'] as String?,
      documents: (json['documents'] as List<dynamic>?)
          ?.map((e) => Document.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$CreateReportToJson(CreateReport instance) =>
    <String, dynamic>{
      'department_id': instance.departmentId,
      'report_about': instance.reportAbout,
      'report_or_solution': instance.reportOrSolution,
      'documents': instance.documents,
    };
