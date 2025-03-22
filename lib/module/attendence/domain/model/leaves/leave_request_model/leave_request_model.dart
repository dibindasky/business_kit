import 'package:bizkit/module/attendence/domain/model/attendence/create_report/document.dart';
import 'package:json_annotation/json_annotation.dart';

part 'leave_request_model.g.dart';

@JsonSerializable()
class LeaveRequestModel {
  @JsonKey(name: 'from_date')
  String? fromDate;
  @JsonKey(name: 'to_date')
  String? toDate;
  String? reason;
  @JsonKey(name: 'custom_dates')
  List<String>? customDates;
  @JsonKey(name: 'leave_category')
  String? leaveCategory;
    @JsonKey(name: 'attachments')
  List<Document>? documents;

  LeaveRequestModel({
    this.fromDate,
    this.toDate,
    this.reason,
    this.customDates,
    this.leaveCategory,
    this.documents,
  });

  factory LeaveRequestModel.fromJson(Map<String, dynamic> json) {
    return _$LeaveRequestModelFromJson(json);
  }

  Map<String, dynamic> toJson() {
    Map<String, dynamic> data = {};
    if (fromDate != null) data['from_date'] = fromDate;
    if (toDate != null) data['to_date'] = toDate;
    if (reason != null) data['reason'] = reason;
    if (customDates != null) data['custom_dates'] = customDates;
    if (leaveCategory != null) data['leave_category'] = leaveCategory;
    if (documents != null) data['attachments'] = documents;
    return data;
  }
}
