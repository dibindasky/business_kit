import 'dart:developer';

import 'package:bizkit/core/api_endpoints/api_endpoints.dart';
import 'package:bizkit/core/model/failure/failure.dart';
import 'package:bizkit/core/model/page_query/page_query.dart';
import 'package:bizkit/module/attendence/domain/model/attendence/attendence_model/attendence_model.dart';
import 'package:bizkit/module/attendence/domain/model/attendence/attendence_responce/attendence_responce.dart';
import 'package:bizkit/module/attendence/domain/model/attendence/break_request_model/break_request_model.dart';
import 'package:bizkit/module/attendence/domain/model/attendence/clock_in_model/clock_in_model.dart';
import 'package:bizkit/module/attendence/domain/model/attendence/clock_out_model/clock_out_model.dart';
import 'package:bizkit/module/attendence/domain/model/attendence/early_late_log_get_response_model/early_late_log_get_response_model.dart';
import 'package:bizkit/module/attendence/domain/model/attendence/early_late_log_request/early_late_log_request.dart';
import 'package:bizkit/module/attendence/domain/repository/service/attendence_repo.dart';
import 'package:bizkit/module/task/domain/model/success_responce/success_responce.dart';
import 'package:bizkit/service/api_service/api_service.dart';
import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';

class AttendenceService implements AttendenceRepo {
  final ApiService apiService = ApiService();

  @override
  Future<Either<Failure, AttendenceResponce>> getAttendence(
      {required AttendenceModel attendenceModel}) async {
    try {
      final response = await apiService.post(
        ApiEndPoints.attendence,
        data: attendenceModel.toJson(),
      );

      var data =
          (response.data as Map<String, dynamic>?)?['data'] as List<dynamic>?;
      if (data?.isEmpty ?? true) {
        return Left(Failure(message: 'Attendance not fouond for employee'));
      }
      var model =
          AttendenceResponce.fromJson(data!.first as Map<String, dynamic>);
      return Right(model);
    } on DioException catch (e) {
      log('DioException getAttendence $e');
      return Left(Failure.fromError(e.response?.data));
    } catch (e) {
      log('catch getAttendence $e');
      return Left(Failure.fromError());
    }
  }

  @override
  Future<Either<Failure, List<AttendenceResponce>>> getAttendenceList(
      {required AttendenceModel attendenceModel}) async {
    try {
      final response = await apiService.post(
        ApiEndPoints.attendence,
        data: attendenceModel.toJson(),
      );

      var data =
          (response.data as Map<String, dynamic>?)?['data'] as List<dynamic>?;
      if (data?.isEmpty ?? true) {
        return Left(Failure(message: 'Attendance not fouond for employee'));
      }
      List<AttendenceResponce> models = data
              ?.map(
                  (e) => AttendenceResponce.fromJson(e as Map<String, dynamic>))
              .toList() ??
          <AttendenceResponce>[];
      return Right(models);
    } on DioException catch (e) {
      log('DioException getAttendenceList $e');
      return Left(Failure.fromError(e.response?.data));
    } catch (e) {
      log('catch getAttendenceList $e');
      return Left(Failure.fromError());
    }
  }

  @override
  Future<Either<Failure, SuccessResponce>> clockIn(
      {required ClockInModel clockIn}) async {
    try {
      final response = await apiService.post(
        ApiEndPoints.clockInOrOut,
        data: clockIn.toJson(),
      );

      return Right(SuccessResponce.fromJson(response.data));
    } on DioException catch (e) {
      log('DioException clockIn $e');
      return Left(Failure.fromError(e.response?.data));
    } catch (e) {
      log('catch clockIn $e');
      return Left(Failure.fromError());
    }
  }

  @override
  Future<Either<Failure, SuccessResponce>> clockOut(
      {required ClockOutModel clockOut}) async {
    try {
      final response = await apiService.patch(
        ApiEndPoints.clockInOrOut,
        data: clockOut.toJson(),
      );

      return Right(SuccessResponce.fromJson(response.data));
    } on DioException catch (e) {
      log('DioException clockOut $e');
      return Left(Failure.fromError(e.response?.data));
    } catch (e) {
      log('catch clockOut $e');
      return Left(Failure.fromError());
    }
  }

  @override
  Future<Either<Failure, SuccessResponce>> markBreak(
      {required BreakRequestModel breakRequestModel}) async {
    try {
      final response = await apiService.patch(
        ApiEndPoints.breakOutOrIn,
        data: breakRequestModel.toJson(),
      );

      return Right(SuccessResponce.fromJson(response.data));
    } on DioException catch (e) {
      log('DioException markBreak $e');
      return Left(Failure.fromError(e.response?.data));
    } catch (e) {
      log('catch markBreak $e');
      return Left(Failure.fromError());
    }
  }

  @override
  Future<Either<Failure, SuccessResponce>> earlyLateLogRequest(
      {required EarlyLateLogRequest earlyLateLog}) async {
    try {
      final response = await apiService.post(
        ApiEndPoints.earlyLateLogRequest,
        data: earlyLateLog.toJson(),
      );

      return Right(SuccessResponce.fromJson(response.data));
    } on DioException catch (e) {
      log('DioException earlyLateLogRequest $e');
      return Left(Failure.fromError(e.response?.data));
    } catch (e) {
      log('catch earlyLateLogRequest $e');
      return Left(Failure.fromError());
    }
  }

  @override
  Future<Either<Failure, EarlyLateLogGetResponseModel>> getEarlyLateLogRequests(
      {required PageQuery page}) async {
    try {
      final response = await apiService.get(
        ApiEndPoints.earlyLateLogRequest,
        queryParameters: page.toJson(),
      );

      return Right(EarlyLateLogGetResponseModel.fromJson(response.data));
    } on DioException catch (e) {
      log('DioException getEarlyLateLogRequests $e');
      return Left(Failure.fromError(e.response?.data));
    } catch (e) {
      log('catch getEarlyLateLogRequests $e');
      return Left(Failure.fromError());
    }
  }
}
