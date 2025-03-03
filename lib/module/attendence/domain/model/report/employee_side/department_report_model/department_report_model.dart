import 'package:json_annotation/json_annotation.dart';

import 'department.dart';

part 'department_report_model.g.dart';

@JsonSerializable()
class DepartmentReportModel {
  List<Department>? departments;

  DepartmentReportModel({this.departments});

  factory DepartmentReportModel.fromJson(Map<String, dynamic> json) {
    return _$DepartmentReportModelFromJson(json);
  }

  Map<String, dynamic> toJson() => _$DepartmentReportModelToJson(this);

  DepartmentReportModel copyWith({
    List<Department>? departments,
  }) {
    return DepartmentReportModel(
      departments: departments ?? this.departments,
    );
  }
}
