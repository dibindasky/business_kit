// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'report_respond.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ReportRespond _$ReportRespondFromJson(Map<String, dynamic> json) =>
    ReportRespond(
      caseId: json['case_id'] as String?,
      reportOrSolution: json['report_or_solution'] as String?,
      status: json['status'] as String?,
      reOpen: json['re_open'] as bool?,
    );

Map<String, dynamic> _$ReportRespondToJson(ReportRespond instance) =>
    <String, dynamic>{
      'case_id': instance.caseId,
      'report_or_solution': instance.reportOrSolution,
      'status': instance.status,
      're_open': instance.reOpen,
    };
