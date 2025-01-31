import 'dart:developer';

import 'package:bizkit/core/api_endpoints/api_endpoints.dart';
import 'package:bizkit/core/model/failure/failure.dart';
import 'package:bizkit/module/attendence/domain/model/attendence/attendence_model/attendence_model.dart';
import 'package:bizkit/module/attendence/domain/model/attendence/attendence_responce/attendence_responce.dart';
import 'package:bizkit/module/attendence/domain/model/attendence/clock_in_model/clock_in_model.dart';
import 'package:bizkit/module/attendence/domain/model/attendence/clock_out_model/clock_out_model.dart';
import 'package:bizkit/module/attendence/domain/model/pelt_and_pell/own_pelt_and_pell_details/own_pelt_and_pell_details.dart';
import 'package:bizkit/module/attendence/domain/repository/service/attendence_repo.dart';
import 'package:bizkit/module/task/domain/model/success_responce/success_responce.dart';
import 'package:bizkit/service/api_service/api_service.dart';
import 'package:bizkit/utils/constants/constant.dart';
import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';

class AttendenceService implements AttendenceRepo {
  final ApiService apiService = ApiService();
  @override
  Future<Either<Failure, OwnPeltAndPellDetails>>
      getOwnPeltAndPellDetails() async {
    try {
      final response = await apiService.get(ApiEndPoints.pellAndPeltDetails);

      return Right(OwnPeltAndPellDetails.fromJson(response.data));
    } on DioException catch (e) {
      log('DioException getOwnPeltAndPellDetails $e');
      return Left(Failure(message: e.message ?? errorMessage));
    } catch (e) {
      log('catch getOwnPeltAndPellDetails $e');
      return Left(Failure(message: '$e'));
    }
  }

  @override
  Future<Either<Failure, AttendenceResponce>> getAttendence(
      {required AttendenceModel attendenceModel}) async {
    try {
      final response = await apiService.get(
        ApiEndPoints.attendence,
        data: attendenceModel.toJson(),
      );

      return Right(AttendenceResponce.fromJson(response.data));
    } on DioException catch (e) {
      log('DioException getAttendence $e');
      return Left(Failure(message: e.message ?? errorMessage));
    } catch (e) {
      log('catch getAttendence $e');
      return Left(Failure(message: '$e'));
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
      return Left(Failure(message: e.message ?? errorMessage));
    } catch (e) {
      log('catch clockIn $e');
      return Left(Failure(message: '$e'));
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
      return Left(Failure(message: e.message ?? errorMessage));
    } catch (e) {
      log('catch clockOut $e');
      return Left(Failure(message: '$e'));
    }
  }
}
