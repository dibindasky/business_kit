import 'package:bizkit/utils/intl/intl_date_formater.dart';
import 'package:json_annotation/json_annotation.dart';

part 'pending_pell_and_pelt_req.g.dart';

@JsonSerializable()
class PendingPellAndPeltReq {
  @JsonKey(name: '_id')
  String? id;
  @JsonKey(name: 'login_time')
  String? loginTime;
  @JsonKey(name: 'logout_time')
  String? logoutTime;
  @JsonKey(name: 'work_mode')
  String? workMode;
  @JsonKey(name: 'from_date')
  String? fromDate;
  @JsonKey(name: 'to_date')
  String? toDate;
  String? status;
  String? reason;
  @JsonKey(name: 'user_id')
  String? userId;
  @JsonKey(name: 'employee_id')
  String? employeeId;
  @JsonKey(name: 'branch_id')
  String? branchId;

  PendingPellAndPeltReq({
    this.id,
    this.loginTime,
    this.logoutTime,
    this.workMode,
    this.fromDate,
    this.toDate,
    this.status,
    this.reason,
    this.userId,
    this.employeeId,
    this.branchId,
  });

  factory PendingPellAndPeltReq.fromJson(Map<String, dynamic> json) {
    // return _$PendingPellAndPeltReqFromJson(json);
    return PendingPellAndPeltReq(
      id: json['_id'] as String?,
      loginTime:
          DateTimeFormater.convertHHMMutcToLocal(json['login_time'] as String?),
      logoutTime: DateTimeFormater.convertHHMMutcToLocal(
          json['logout_time'] as String?),
      workMode: json['work_mode'] as String?,
      fromDate: json['from_date'] as String?,
      toDate: json['to_date'] as String?,
      status: json['status'] as String?,
      reason: json['reason'] as String?,
      userId: json['user_id'] as String?,
      employeeId: json['employee_id'] as String?,
      branchId: json['branch_id'] as String?,
    );
  }
  Map<String, dynamic> toJson() => _$PendingPellAndPeltReqToJson(this);

  PendingPellAndPeltReq copyWith({
    String? id,
    String? loginTime,
    String? logoutTime,
    String? workMode,
    String? fromDate,
    String? toDate,
    String? status,
    String? reason,
    String? userId,
    String? employeeId,
    String? branchId,
  }) {
    return PendingPellAndPeltReq(
      id: id ?? this.id,
      loginTime: loginTime ?? this.loginTime,
      logoutTime: logoutTime ?? this.logoutTime,
      workMode: workMode ?? this.workMode,
      fromDate: fromDate ?? this.fromDate,
      toDate: toDate ?? this.toDate,
      status: status ?? this.status,
      reason: reason ?? this.reason,
      userId: userId ?? this.userId,
      employeeId: employeeId ?? this.employeeId,
      branchId: branchId ?? this.branchId,
    );
  }

  bool isExpiredPendingPellAndPelt() {
    final data = DateTime.tryParse(toDate ?? '');
    if (data == null) {
      return false;
    }
    if (DateTime.now().isAfter(data)) {
      return true;
    } else {
      return false;
    }
  }
}
