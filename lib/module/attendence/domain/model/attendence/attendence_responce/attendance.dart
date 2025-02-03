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
  @JsonKey(name: 'logout_time')
  String? logoutTime;
  @JsonKey(name: 'login_time')
  String? loginTime;
  @JsonKey(name: 'logout_location')
  List<double>? logoutLocation;
  @JsonKey(name: 'login_location')
  List<double>? loginLocation;
  String? date;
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
  List<Break>? breaks;

  Attendance({
    this.id,
    this.userId,
    this.employeeId,
    this.loginTime,
    this.logoutTime,
    this.loginLocation,
    this.logoutLocation,
    this.date,
    this.expectedLoginTime,
    this.expectedLogoutTime,
    this.expectedLoginLocation,
    this.expectedWorkMode,
    this.isPresent,
    this.branchId,
    this.lateLoginRequestId,
    this.breaks,
  });

  factory Attendance.fromJson(Map<String, dynamic> json) {
    // default generated fromJson use if needed
    // return _$AttendanceFromJson(json);

    // custom form json
    return Attendance(
      id: json['_id'] as String?,
      userId: json['user_id'] as String?,
      employeeId: json['employee_id'] as String?,
      logoutTime: DateTimeFormater.convertHHMMutcToLocal(
          json['logout_time'] as String?),
      loginTime:
          DateTimeFormater.convertHHMMutcToLocal(json['login_time'] as String?),
      loginLocation: (json['login_location'] as List<dynamic>?)
          ?.map((e) => double.tryParse(e.toString()) ?? 00.00)
          .toList(),
      logoutLocation: (json['logout_location'] as List<dynamic>?)
          ?.map((e) => double.tryParse(e.toString()) ?? 00.00)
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
      breaks: (json['breaks'] as List<dynamic>?)
          ?.map((e) => Break.fromJson(e as Map<String, dynamic>))
          .toList(),
    );
  }

  Map<String, dynamic> toJson() => _$AttendanceToJson(this);
}
