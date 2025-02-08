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
  String? attachement;

  LeaveRequestModel({
    this.fromDate,
    this.toDate,
    this.reason,
    this.customDates,
    this.leaveCategory,
    this.attachement,
  });

  factory LeaveRequestModel.fromJson(Map<String, dynamic> json) {
    return _$LeaveRequestModelFromJson(json);
  }

  Map<String, dynamic> toJson() => _$LeaveRequestModelToJson(this);
}
