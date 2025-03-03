import 'package:json_annotation/json_annotation.dart';

import 'branch_detail.dart';
import 'working_hours.dart';

part 'department.g.dart';

@JsonSerializable()
class Department {
  String? department;
  String? organization;
  @JsonKey(name: 'working_hours')
  WorkingHours? workingHours;
  String? branch;
  @JsonKey(name: '_id')
  String? id;
  @JsonKey(name: 'branch_details')
  List<BranchDetail>? branchDetails;

  Department({
    this.department,
    this.organization,
    this.workingHours,
    this.branch,
    this.id,
    this.branchDetails,
  });

  factory Department.fromJson(Map<String, dynamic> json) {
    return _$DepartmentFromJson(json);
  }

  Map<String, dynamic> toJson() => _$DepartmentToJson(this);

  Department copyWith({
    String? department,
    String? organization,
    WorkingHours? workingHours,
    String? branch,
    String? id,
    List<BranchDetail>? branchDetails,
  }) {
    return Department(
      department: department ?? this.department,
      organization: organization ?? this.organization,
      workingHours: workingHours ?? this.workingHours,
      branch: branch ?? this.branch,
      id: id ?? this.id,
      branchDetails: branchDetails ?? this.branchDetails,
    );
  }
}
