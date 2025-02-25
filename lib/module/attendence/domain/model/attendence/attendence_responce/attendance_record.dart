import 'package:bizkit/module/attendence/domain/model/attendence/attendence_responce/marked_by.dart';
import 'package:bizkit/utils/intl/intl_date_formater.dart';

class AttendanceRecord {
  final String? loginId;
  final String? loginTime;
  final List<double>? loginLocation;
  final String? loginLocationString;
  final String? preferredWorkMode;
  final String? logoutTime;
  final List<double>? logoutLocation;
  final String? logoutLocationString;
  final MarkedBy? loginMarkedBy;
  final MarkedBy? logoutMarkedBy;

  AttendanceRecord({
    this.loginId,
    this.loginTime,
    this.loginLocation,
    this.loginLocationString,
    this.preferredWorkMode,
    this.logoutTime,
    this.logoutLocation,
    this.logoutLocationString,
    this.loginMarkedBy,
    this.logoutMarkedBy,
  });

  factory AttendanceRecord.fromJson(Map<String, dynamic> json) {
    return AttendanceRecord(
      loginId: json['login_id'] as String?,
      loginTime:
          DateTimeFormater.convertHHMMutcToLocal(json['login_time'] as String?),
      loginLocation: (json['login_location'] as List?)
          ?.map((e) => double.tryParse(e.toString()) ?? 00.00)
          .toList(),
      loginLocationString: json['login_location_string'] as String?,
      preferredWorkMode: json['preffered_work_mode'] as String?,
      logoutTime: DateTimeFormater.convertHHMMutcToLocal(
          json['logout_time'] as String?),
      logoutLocation: (json['logout_location'] as List?)
          ?.map((e) => double.tryParse(e.toString()) ?? 00.00)
          .toList(),
      logoutLocationString: json['logout_location_string'] as String?,
      loginMarkedBy: json['login_marked_by'] != null
          ? MarkedBy.fromJson(json['login_marked_by'])
          : null,
      logoutMarkedBy: json['logout_marked_by'] != null
          ? MarkedBy.fromJson(json['logout_marked_by'])
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'login_id': loginId,
      'login_time': loginTime,
      'login_location': loginLocation,
      'login_location_string': loginLocationString,
      'preffered_work_mode': preferredWorkMode,
      'logout_time': logoutTime,
      'logout_location': logoutLocation,
      'logout_location_string': logoutLocationString,
      'login_marked_by': loginMarkedBy?.toJson(),
      'logout_marked_by': logoutMarkedBy?.toJson(),
    };
  }
}
