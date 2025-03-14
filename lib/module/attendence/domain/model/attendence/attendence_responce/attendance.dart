import 'package:bizkit/module/attendence/domain/model/attendence/attendence_responce/attendance_record.dart';
import 'package:bizkit/module/attendence/domain/model/attendence/attendence_responce/marked_by.dart';
import 'package:bizkit/utils/intl/intl_date_formater.dart';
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
  String? date;
  @JsonKey(name: 'clock_in_out_logs')
  List<AttendanceRecord>? attendaceRecord;
  @JsonKey(name: 'expected_login_time')
  String? expectedLoginTime;
  @JsonKey(name: 'expected_logout_time')
  String? expectedLogoutTime;
  @JsonKey(name: 'expected_login_location')
  List<double>? expectedLoginLocation;
  @JsonKey(name: 'expected_work_mode')
  String? expectedWorkMode;
  @JsonKey(name: 'is_present')
  bool? isPresent;
  @JsonKey(name: 'branch_id')
  String? branchId;
  @JsonKey(name: 'late_login_request_id')
  String? lateLoginRequestId;
  @JsonKey(name: 'early_logout_request_id')
  String? earlyLogoutRequestId;
  List<Break>? breaks;
  @JsonKey(name: 'late_login_accepted_by')
  MarkedBy? lateLoginAcceptedBy;
  @JsonKey(name: 'late_login_rejected_by')
  MarkedBy? lateLoginRejectedBy;
  @JsonKey(name: 'early_logout_accepted_by')
  MarkedBy? earlyLogoutAcceptedBy;
  @JsonKey(name: 'early_logout_rejected_by')
  MarkedBy? earlyLogoutRejectedBy;

  Attendance({
    this.id,
    this.userId,
    this.employeeId,
    this.attendaceRecord,
    this.date,
    this.expectedLoginTime,
    this.expectedLogoutTime,
    this.expectedLoginLocation,
    this.expectedWorkMode,
    this.isPresent,
    this.branchId,
    this.lateLoginRequestId,
    this.breaks,
    this.earlyLogoutAcceptedBy,
    this.earlyLogoutRejectedBy,
    this.earlyLogoutRequestId,
    this.lateLoginAcceptedBy,
    this.lateLoginRejectedBy,
  });

  factory Attendance.fromJson(Map<String, dynamic> json) {
    // default generated fromJson use if needed
    // return _$AttendanceFromJson(json);

    // custom form json
    return Attendance(
      id: json['_id'] as String?,
      userId: json['user_id'] as String?,
      employeeId: json['employee_id'] as String?,
      attendaceRecord: (json['clock_in_out_logs'] as List<dynamic>?)
          ?.map((e) => AttendanceRecord.fromJson(e as Map<String, dynamic>))
          .toList(),
      date: json['date'] as String?,
      expectedLogoutTime: DateTimeFormater.convertHHMMutcToLocal(
          json['expected_logout_time'] as String?),
      expectedLoginTime: DateTimeFormater.convertHHMMutcToLocal(
          json['expected_login_time'] as String?),
      expectedLoginLocation: (json['expected_login_location'] as List<dynamic>?)
          ?.map((e) => double.tryParse(e.toString()) ?? 00.00)
          .toList(),
      expectedWorkMode: json['expected_work_mode'] as String?,
      isPresent: json['is_present'] as bool?,
      branchId: json['branch_id'] as String?,
      lateLoginRequestId: json['late_login_request_id'] as String?,
      earlyLogoutRequestId: json['early_logout_request_id'] as String?,
      breaks: (json['breaks'] as List<dynamic>?)
          ?.map((e) => Break.fromJson(e as Map<String, dynamic>))
          .toList(),
      lateLoginAcceptedBy: json['late_login_accepted_by'] != null
          ? MarkedBy.fromJson(
              json['late_login_accepted_by'] as Map<String, dynamic>)
          : null,
      lateLoginRejectedBy: json['late_login_rejected_by'] != null
          ? MarkedBy.fromJson(
              json['late_login_rejected_by'] as Map<String, dynamic>)
          : null,
      earlyLogoutAcceptedBy: json['early_logout_accepted_by'] != null
          ? MarkedBy.fromJson(
              json['early_logout_accepted_by'] as Map<String, dynamic>)
          : null,
      earlyLogoutRejectedBy: json['early_logout_rejected_by'] != null
          ? MarkedBy.fromJson(
              json['early_logout_rejected_by'] as Map<String, dynamic>)
          : null,
    );
  }

  Map<String, dynamic> toJson() => _$AttendanceToJson(this);
}
