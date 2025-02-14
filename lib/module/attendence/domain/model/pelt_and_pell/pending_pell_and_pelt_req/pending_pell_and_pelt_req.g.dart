// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'pending_pell_and_pelt_req.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

PendingPellAndPeltReq _$PendingPellAndPeltReqFromJson(
        Map<String, dynamic> json) =>
    PendingPellAndPeltReq(
      id: json['_id'] as String?,
      loginTime: json['login_time'] as String?,
      logoutTime: json['logout_time'] as String?,
      workMode: json['work_mode'] as String?,
      fromDate: json['from_date'] as String?,
      toDate: json['to_date'] as String?,
      status: json['status'] as String?,
      reason: json['reason'] as String?,
      userId: json['user_id'] as String?,
      employeeId: json['employee_id'] as String?,
      branchId: json['branch_id'] as String?,
    );

Map<String, dynamic> _$PendingPellAndPeltReqToJson(
        PendingPellAndPeltReq instance) =>
    <String, dynamic>{
      '_id': instance.id,
      'login_time': instance.loginTime,
      'logout_time': instance.logoutTime,
      'work_mode': instance.workMode,
      'from_date': instance.fromDate,
      'to_date': instance.toDate,
      'status': instance.status,
      'reason': instance.reason,
      'user_id': instance.userId,
      'employee_id': instance.employeeId,
      'branch_id': instance.branchId,
    };
