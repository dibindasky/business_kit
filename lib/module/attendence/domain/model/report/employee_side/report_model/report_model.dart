import 'package:bizkit/utils/intl/intl_date_formater.dart';
import 'package:json_annotation/json_annotation.dart';

import 'conversation.dart';

part 'report_model.g.dart';

@JsonSerializable()
class ReportModel {
  @JsonKey(name: '_id')
  String? id;

  @JsonKey(name: 'department_id')
  String? departmentId;

  @JsonKey(name: 'report_about')
  String? reportAbout;

  String? status;
  List<Conversation>? conversations;

  @JsonKey(name: 'reported_at')
  String? reportedAt;

  @JsonKey(name: 'documents')
  List<String>? document;

  // Newly added fields
  String? designation;
  String? department;
  String? name;

  @JsonKey(name: 'user_id')
  String? userId;

  @JsonKey(name: 'case_number')
  String? caseNumber;

  @JsonKey(name: 'reporter_viewed')
  bool? reporterViewed;

  @JsonKey(name: 'responder_viewed')
  bool? responderViewed;

  ReportModel({
    this.id,
    this.departmentId,
    this.reportAbout,
    this.status,
    this.conversations,
    this.reportedAt,
    this.document,
    this.designation,
    this.department,
    this.name,
    this.userId,
    this.caseNumber,
    this.reporterViewed,
    this.responderViewed,
  });

  factory ReportModel.fromJson(Map<String, dynamic> json) {
    return ReportModel(
      id: json['_id'] as String?,
      departmentId: json['department_id'] as String?,
      reportAbout: json['report_about'] as String?,
      status: json['status'] as String?,
      conversations: (json['conversations'] as List<dynamic>?)
          ?.map((e) => Conversation.fromJson(e as Map<String, dynamic>))
          .toList(),
      document: (json['documents'] as List<dynamic>?)
          ?.map((e) => e as String)
          .toList(),
      reportedAt: DateTimeFormater.formatDateOnly(
          (json['reported_at'] as String?) ?? ''),
      designation: json['designation'] as String?,
      department: json['department'] as String?,
      name: json['name'] as String?,
      userId: json['user_id'] as String?,
      caseNumber: json['case_number'] as String?,
      reporterViewed: json['reporter_viewed'] as bool?,
      responderViewed: json['responder_viewed'] as bool?,
    );
  }

  Map<String, dynamic> toJson() {
    final json = _$ReportModelToJson(this);
    json.removeWhere(
        (key, value) => value == null || (value is String && value.isEmpty));
    return json;
  }

  ReportModel copyWith({
    String? id,
    String? departmentId,
    String? reportAbout,
    String? status,
    List<Conversation>? conversations,
    String? reportedAt,
    List<String>? document,
    String? designation,
    String? department,
    String? name,
    String? userId,
    String? caseNumber,
    bool? reporterViewed,
    bool? responderViewed,
  }) {
    return ReportModel(
      id: id ?? this.id,
      departmentId: departmentId ?? this.departmentId,
      reportAbout: reportAbout ?? this.reportAbout,
      status: status ?? this.status,
      conversations: conversations ?? this.conversations,
      reportedAt: reportedAt ?? this.reportedAt,
      document: document ?? this.document,
      designation: designation ?? this.designation,
      department: department ?? this.department,
      name: name ?? this.name,
      userId: userId ?? this.userId,
      caseNumber: caseNumber ?? this.caseNumber,
      reporterViewed: reporterViewed ?? this.reporterViewed,
      responderViewed: responderViewed ?? this.responderViewed,
    );
  }
}
