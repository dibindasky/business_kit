import 'package:json_annotation/json_annotation.dart';

import 'document.dart';

part 'create_report.g.dart';

@JsonSerializable()
class CreateReport {
  @JsonKey(name: 'department_id')
  String? departmentId;
  @JsonKey(name: 'report_about')
  String? reportAbout;
  @JsonKey(name: 'report_or_solution')
  String? reportOrSolution;
  List<Document>? documents;

  CreateReport({
    this.departmentId,
    this.reportAbout,
    this.reportOrSolution,
    this.documents,
  });

  factory CreateReport.fromJson(Map<String, dynamic> json) {
    return _$CreateReportFromJson(json);
  }

  Map<String, dynamic> toJson() => _$CreateReportToJson(this);

  CreateReport copyWith({
    String? departmentId,
    String? reportAbout,
    String? reportOrSolution,
    List<Document>? documents,
  }) {
    return CreateReport(
      departmentId: departmentId ?? this.departmentId,
      reportAbout: reportAbout ?? this.reportAbout,
      reportOrSolution: reportOrSolution ?? this.reportOrSolution,
      documents: documents ?? this.documents,
    );
  }
}
