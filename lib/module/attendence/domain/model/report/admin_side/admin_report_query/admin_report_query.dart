import 'package:json_annotation/json_annotation.dart';

part 'admin_report_query.g.dart';

@JsonSerializable()
class AdminReportQuery {
  @JsonKey(name: 'report_type')
  String? reportType;
  @JsonKey(name: 'case_id')
  String? caseId;
  @JsonKey(name: 'department_id')
  String? departmentId;

  AdminReportQuery({this.reportType, this.caseId, this.departmentId});

  factory AdminReportQuery.fromJson(Map<String, dynamic> json) {
    return _$AdminReportQueryFromJson(json);
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = {};
    if (reportType != null && reportType!.isNotEmpty) {
      data["report_type"] = reportType;
    }
    if (caseId != null && caseId!.isNotEmpty) {
      data["case_id"] = caseId;
    }
    if (departmentId != null && departmentId!.isNotEmpty) {
      data["department_id"] = departmentId;
    }
    return data;
    // final json = _$AdminReportQueryToJson(this);
    // json.removeWhere(
    //     (key, value) => value == null || (value is String && value.isEmpty));
    // return json;
  }

  AdminReportQuery copyWith({
    String? reportType,
    String? caseId,
    String? departmentId,
  }) {
    return AdminReportQuery(
      reportType: reportType ?? this.reportType,
      caseId: caseId ?? this.caseId,
      departmentId: departmentId ?? this.departmentId,
    );
  }
}
