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

  AttendenceModel({this.employeeId, this.fromDate, this.toDate});

  factory AttendenceModel.fromJson(Map<String, dynamic> json) {
    return _$AttendenceModelFromJson(json);
  }

  Map<String, dynamic> toJson() => _$AttendenceModelToJson(this);
}
