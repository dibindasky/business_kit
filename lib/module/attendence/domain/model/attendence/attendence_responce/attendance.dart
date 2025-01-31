import 'package:json_annotation/json_annotation.dart';

import 'break.dart';

part 'attendance.g.dart';

@JsonSerializable()
class Attendance {
  @JsonKey(name: '_id')
  String? id;
  @JsonKey(name: 'user_id')
  String? userId;
  @JsonKey(name: 'employee_id')
  String? employeeId;
  @JsonKey(name: 'login_time')
  String? loginTime;
  @JsonKey(name: 'login_location')
  List<int>? loginLocation;
  String? date;
  @JsonKey(name: 'expected_login_time')
  String? expectedLoginTime;
  @JsonKey(name: 'expected_login_location')
  List<String>? expectedLoginLocation;
  @JsonKey(name: 'expected_work_mode')
  String? expectedWorkMode;
  @JsonKey(name: 'is_present')
  bool? isPresent;
  @JsonKey(name: 'branch_id')
  String? branchId;
  @JsonKey(name: 'late_login_request_id')
  String? lateLoginRequestId;
  List<Break>? breaks;

  Attendance({
    this.id,
    this.userId,
    this.employeeId,
    this.loginTime,
    this.loginLocation,
    this.date,
    this.expectedLoginTime,
    this.expectedLoginLocation,
    this.expectedWorkMode,
    this.isPresent,
    this.branchId,
    this.lateLoginRequestId,
    this.breaks,
  });

  factory Attendance.fromJson(Map<String, dynamic> json) {
    return _$AttendanceFromJson(json);
  }

  Map<String, dynamic> toJson() => _$AttendanceToJson(this);
}
