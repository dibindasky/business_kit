import 'package:json_annotation/json_annotation.dart';

part 'report_respond.g.dart';

@JsonSerializable()
class ReportRespond {
  @JsonKey(name: 'case_id')
  String? caseId;
  @JsonKey(name: 'report_or_solution')
  String? reportOrSolution;
  @JsonKey(name: 'status')
  String? status;
  @JsonKey(name: 're_open')
  bool? reOpen;

  ReportRespond({this.caseId, this.reportOrSolution, this.status, this.reOpen});

  factory ReportRespond.fromJson(Map<String, dynamic> json) {
    return _$ReportRespondFromJson(json);
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = {};

    if (caseId != null && caseId!.isNotEmpty) {
      data['case_id'] = caseId;
    }
    if (reportOrSolution != null && reportOrSolution!.isNotEmpty) {
      data['report_or_solution'] = reportOrSolution;
    }
    if (status != null && status!.isNotEmpty) {
      data['status'] = status;
    }
    if (reOpen != null) {
      data['re_open'] = reOpen;
    }

    return data;
  }

  ReportRespond copyWith(
      {String? caseId,
      String? reportOrSolution,
      String? status,
      bool? reOpen}) {
    return ReportRespond(
      caseId: caseId ?? this.caseId,
      reportOrSolution: reportOrSolution ?? this.reportOrSolution,
      status: status ?? this.status,
      reOpen: reOpen ?? this.reOpen,
    );
  }
}
