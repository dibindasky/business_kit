import 'package:json_annotation/json_annotation.dart';

part 'early_late_log_request.g.dart';

@JsonSerializable()
class EarlyLateLogRequest {
  @JsonKey(name: 'login_time')
  String? loginTime;
  String? reason;
  String? date;
  @JsonKey(name: 'logout_time')
  String? logoutTime;

  EarlyLateLogRequest({
    this.loginTime,
    this.reason,
    this.date,
    this.logoutTime,
  });

  factory EarlyLateLogRequest.fromJson(Map<String, dynamic> json) {
    return _$EarlyLateLogRequestFromJson(json);
  }

  Map<String, dynamic> toJson() => _$EarlyLateLogRequestToJson(this);

  EarlyLateLogRequest copyWith({
    String? loginTime,
    String? reason,
    String? date,
    String? logoutTime,
  }) {
    return EarlyLateLogRequest(
      loginTime: loginTime ?? this.loginTime,
      reason: reason ?? this.reason,
      date: date ?? this.date,
      logoutTime: logoutTime ?? this.logoutTime,
    );
  }
}
