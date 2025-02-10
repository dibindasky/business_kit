import 'package:json_annotation/json_annotation.dart';

part 'pell_and_pelt_request.g.dart';

@JsonSerializable()
class PellAndPeltRequest {
  @JsonKey(name: 'login_time')
  String? loginTime;
  @JsonKey(name: 'logout_time')
  String? logoutTime;
  @JsonKey(name: 'buffer_time')
  String? bufferTime;
  @JsonKey(name: 'work_mode')
  String? workMode;
  @JsonKey(name: 'from_date')
  String? fromDate;
  @JsonKey(name: 'to_date')
  String? toDate;
  String? reason;

  PellAndPeltRequest({
    this.loginTime,
    this.logoutTime,
    this.bufferTime,
    this.workMode,
    this.fromDate,
    this.toDate,
    this.reason,
  });

  factory PellAndPeltRequest.fromJson(Map<String, dynamic> json) {
    return _$PellAndPeltRequestFromJson(json);
  }

  Map<String, dynamic> toJson() {
    final json = _$PellAndPeltRequestToJson(this);
    json.removeWhere(
        (key, value) => value == null || value.toString().trim().isEmpty);
    return json;
  }

  PellAndPeltRequest copyWith({
    String? loginTime,
    String? logoutTime,
    String? bufferTime,
    String? workMode,
    String? fromDate,
    String? toDate,
    String? reason,
  }) {
    return PellAndPeltRequest(
      loginTime: loginTime ?? this.loginTime,
      logoutTime: logoutTime ?? this.logoutTime,
      bufferTime: bufferTime ?? this.bufferTime,
      workMode: workMode ?? this.workMode,
      fromDate: fromDate ?? this.fromDate,
      toDate: toDate ?? this.toDate,
      reason: reason ?? this.reason,
    );
  }
}
