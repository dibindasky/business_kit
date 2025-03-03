import 'package:bizkit/core/model/failure/failure.dart';
import 'package:bizkit/core/model/page_query/page_query.dart';
import 'package:bizkit/module/attendence/domain/model/attendence/attendence_model/attendence_model.dart';
import 'package:bizkit/module/attendence/domain/model/attendence/attendence_responce/attendence_responce.dart';
import 'package:bizkit/module/attendence/domain/model/attendence/break_request_model/break_request_model.dart';
import 'package:bizkit/module/attendence/domain/model/attendence/clock_in_model/clock_in_model.dart';
import 'package:bizkit/module/attendence/domain/model/attendence/clock_out_model/clock_out_model.dart';
import 'package:bizkit/module/attendence/domain/model/attendence/early_late_log_get_response_model/early_late_log_get_response_model.dart';
import 'package:bizkit/module/attendence/domain/model/attendence/early_late_log_request/early_late_log_request.dart';
import 'package:bizkit/module/task/domain/model/success_responce/success_responce.dart';
import 'package:dartz/dartz.dart';

abstract class AttendenceRepo {
  /// get attedndance of a particular date
  Future<Either<Failure, AttendenceResponce>> getAttendence(
      {required AttendenceModel attendenceModel});

  /// get attendance for a particular date
  Future<Either<Failure, List<AttendenceResponce>>> getAttendenceList(
      {required AttendenceModel attendenceModel});

  /// clock in user
  Future<Either<Failure, SuccessResponce>> clockIn(
      {required ClockInModel clockIn});

  // clock out user
  Future<Either<Failure, SuccessResponce>> clockOut(
      {required ClockOutModel clockOut});

  // mark unmark breaks
  Future<Either<Failure, SuccessResponce>> markBreak(
      {required BreakRequestModel breakRequestModel});

  // request early or late login request
  Future<Either<Failure, SuccessResponce>> earlyLateLogRequest(
      {required EarlyLateLogRequest earlyLateLog});

  /// get early and late login requests
  Future<Either<Failure, EarlyLateLogGetResponseModel>> getEarlyLateLogRequests(
      {required PageQuery page});
}
