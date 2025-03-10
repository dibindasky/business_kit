// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'report_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ReportModel _$ReportModelFromJson(Map<String, dynamic> json) => ReportModel(
      id: json['_id'] as String?,
      departmentId: json['department_id'] as String?,
      reportAbout: json['report_about'] as String?,
      status: json['status'] as String?,
      conversations: (json['conversations'] as List<dynamic>?)
          ?.map((e) => Conversation.fromJson(e as Map<String, dynamic>))
          .toList(),
      reportedAt: json['reported_at'] as String?,
      document: (json['documents'] as List<dynamic>?)
          ?.map((e) => e as String)
          .toList(),
      designation: json['designation'] as String?,
      department: json['department'] as String?,
      name: json['name'] as String?,
      userId: json['user_id'] as String?,
      caseNumber: json['case_number'] as String?,
      reporterViewed: json['reporter_viewed'] as bool?,
      responderViewed: json['responder_viewed'] as bool?,
    );

Map<String, dynamic> _$ReportModelToJson(ReportModel instance) =>
    <String, dynamic>{
      '_id': instance.id,
      'department_id': instance.departmentId,
      'report_about': instance.reportAbout,
      'status': instance.status,
      'conversations': instance.conversations,
      'reported_at': instance.reportedAt,
      'documents': instance.document,
      'designation': instance.designation,
      'department': instance.department,
      'name': instance.name,
      'user_id': instance.userId,
      'case_number': instance.caseNumber,
      'reporter_viewed': instance.reporterViewed,
      'responder_viewed': instance.responderViewed,
    };
