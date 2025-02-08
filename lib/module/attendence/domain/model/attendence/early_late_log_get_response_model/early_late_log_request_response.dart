import 'package:json_annotation/json_annotation.dart';

part 'early_late_log_request_response.g.dart';

@JsonSerializable()
class EarlyLateLogRequestResponse {
  @JsonKey(name: '_id')
  String? id;
  @JsonKey(name: 'user_id')
  String? userId;
  @JsonKey(name: 'organization_id')
  String? organizationId;
  @JsonKey(name: 'employee_id')
  String? employeeId;
  String? status;
  String? date;
  @JsonKey(name: 'branch_id')
  String? branchId;
  String? reason;
  String? name;
  @JsonKey(name: 'profile_picture')
  String? profilePicture;
  @JsonKey(name: 'logout_time')
  String? logoutTime;
  @JsonKey(name: 'time_difference')
  int? timeDifference;
  @JsonKey(name: 'early_logout_request')
  bool? earlyLogoutRequest;
  @JsonKey(name: 'expected_logout_time')
  String? expectedLogoutTime;
  @JsonKey(name: 'login_time')
  String? loginTime;
  @JsonKey(name: 'late_login_request')
  bool? lateLoginRequest;
  @JsonKey(name: 'expected_login_time')
  String? expectedLoginTime;

  EarlyLateLogRequestResponse({
    this.id,
    this.userId,
    this.organizationId,
    this.employeeId,
    this.status,
    this.date,
    this.branchId,
    this.reason,
    this.name,
    this.profilePicture,
    this.logoutTime,
    this.timeDifference,
    this.earlyLogoutRequest,
    this.expectedLogoutTime,
    this.loginTime,
    this.lateLoginRequest,
    this.expectedLoginTime,
  });

  factory EarlyLateLogRequestResponse.fromJson(Map<String, dynamic> json) {
    return _$EarlyLateLogRequestResponseFromJson(json);
  }

  Map<String, dynamic> toJson() => _$EarlyLateLogRequestResponseToJson(this);
}
