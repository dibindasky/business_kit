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
  @JsonKey(name: 'working_hours')
  String? workingHours;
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
    this.workingHours,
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
      workingHours: json['working_hours'] as String?,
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

  String calculateWorkingHours() {
    Duration totalDuration = Duration.zero;
    for (var record in (attendaceRecord ?? [])) {
      if (record.loginTime != null) {
        final loginDateTime =
            _getDateTimeFromDateAndTimeString(date ?? '', record.loginTime!);
        final isSameDay = DateTime.now().day == loginDateTime?.day;

        final logoutDateTime = record.logoutTime != null
            ? _getDateTimeFromDateAndTimeString(date ?? '', record.logoutTime!)
            : isSameDay
                ? DateTime.now()
                : DateTime(loginDateTime!.year, loginDateTime.month,
                    loginDateTime.day, 23, 59, 59);

        if (loginDateTime != null && logoutDateTime != null) {
          totalDuration += logoutDateTime.difference(loginDateTime);
        }
      }
    }

    final hours = totalDuration.inHours.toString().padLeft(2, '0');
    final minutes = (totalDuration.inMinutes % 60).toString().padLeft(2, '0');

    return '$hours Hour\n$minutes Min';
  }

  /// return [DateTime] form [date] "YYYY-MM-DD" and [time] "HH:MM"
  DateTime? _getDateTimeFromDateAndTimeString(String date, String time) {
    try {
      final dateParts = date.split('-');
      final timeParts = time.split(':');
      if (dateParts.length != 3 || timeParts.length != 2) {
        return null;
      }

      final year = int.tryParse(dateParts[0]);
      final month = int.tryParse(dateParts[1]);
      final day = int.tryParse(dateParts[2]);
      final hour = int.tryParse(timeParts[0]);
      final minute = int.tryParse(timeParts[1]);

      if ([year, month, day, hour, minute].contains(null)) {
        return null;
      }
      return DateTime(year!, month!, day!, hour!, minute!);
    } catch (e) {
      return null;
    }
  }
}
