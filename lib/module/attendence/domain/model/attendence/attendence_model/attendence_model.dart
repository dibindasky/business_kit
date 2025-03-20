import 'package:json_annotation/json_annotation.dart';

part 'attendence_model.g.dart';

@JsonSerializable()
class AttendenceModel {
  @JsonKey(name: 'employee_id')
  String? employeeId;
  @JsonKey(name: 'from_date')
  String? fromDate;
  @JsonKey(name: 'to_date')
  String? toDate;
  @JsonKey(name: 'page')
  int? page;
  @JsonKey(name: 'page_size')
  int? pageSize;
  @JsonKey(name: 'employee_ids')
  List<String>? employeeIds;

  AttendenceModel(
      {this.employeeId,
      this.fromDate,
      this.toDate,
      this.page,
      this.pageSize,
      this.employeeIds});

  factory AttendenceModel.fromJson(Map<String, dynamic> json) {
    return _$AttendenceModelFromJson(json);
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    if (employeeId != null && employeeId!.isNotEmpty) {
      data['employee_id'] = employeeId;
    }
    if (fromDate != null && fromDate!.isNotEmpty) {
      data['from_date'] = fromDate;
    }
    if (toDate != null && toDate!.isNotEmpty) {
      data['to_date'] = toDate;
    }
    if (page != null) {
      data['page'] = page;
    }
    if (pageSize != null) {
      data['page_size'] = pageSize;
    }
    if (employeeIds != null && employeeIds!.isNotEmpty) {
      data['employee_ids'] = employeeIds;
    }
    return data;
  }
  // Map<String, dynamic> toJson() => _$AttendenceModelToJson(this);
}
