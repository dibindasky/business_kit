import 'package:bizkit/core/routes/route_generator.dart';
import 'package:json_annotation/json_annotation.dart';

import 'attendance.dart';

part 'attendence_responce.g.dart';

@JsonSerializable()
class AttendenceResponce {
  @JsonKey(name: 'employee_id')
  String? employeeId;
  String? name;
  String? email;
  @JsonKey(name: 'profile_picture')
  String? profilePicture;
  String? date;
  String? status;
  Attendance? attendance;

  AttendenceResponce({
    this.employeeId,
    this.name,
    this.email,
    this.profilePicture,
    this.date,
    this.status,
    this.attendance,
  });

  factory AttendenceResponce.fromJson(Map<String, dynamic> json) {
    return _$AttendenceResponceFromJson(json);
  }

  Map<String, dynamic> toJson() => _$AttendenceResponceToJson(this);

  bool showLateReasonField() {
    if (attendance?.lateLoginRequestId != null) return false;
    return true;
  }
}
