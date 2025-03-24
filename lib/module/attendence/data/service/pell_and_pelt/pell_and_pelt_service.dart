import 'dart:developer';

import 'package:bizkit/core/api_endpoints/api_endpoints.dart';
import 'package:bizkit/core/model/failure/failure.dart';
import 'package:bizkit/core/model/success_response_model/success_response_model.dart';
import 'package:bizkit/module/attendence/domain/model/pelt_and_pell/assign_pell_and_pelt/assign_pell_and_pelt.dart';
import 'package:bizkit/module/attendence/domain/model/pelt_and_pell/available_ms_pell_and_pelt/available_ms_pell_and_pelt.dart';
import 'package:bizkit/module/attendence/domain/model/pelt_and_pell/get_pell_and_pelt_query/get_pell_and_pelt_query.dart';
import 'package:bizkit/module/attendence/domain/model/pelt_and_pell/own_pelt_and_pell_details/own_pelt_and_pell_details.dart';
import 'package:bizkit/module/attendence/domain/model/pelt_and_pell/pell_and_pelt_accept_or_reject/pell_and_pelt_accept_or_reject/pell_and_pelt_accept_or_reject.dart';
import 'package:bizkit/module/attendence/domain/model/pelt_and_pell/pell_and_pelt_request/pell_and_pelt_request.dart';
import 'package:bizkit/module/attendence/domain/model/pelt_and_pell/pending_pell_and_pelt_req/pending_pell_and_pelt_req.dart';
import 'package:bizkit/module/attendence/domain/repository/service/pell_and_pelt_repo.dart';
import 'package:bizkit/service/api_service/api_service.dart';
import 'package:bizkit/utils/constants/constant.dart';
import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';

class PellAndPeltService implements PellAndPeltRepo {
  final ApiService apiService = ApiService();
  @override
  Future<Either<Failure, OwnPeltAndPellDetails>> getOwnPeltAndPellDetails(
      {String? employeeId}) async {
    try {
      final response = await apiService.get(ApiEndPoints.pellAndPeltDetails,
          queryParameters:
              employeeId != null ? {'employee_id': employeeId} : null);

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
  Future<Either<Failure, SuccessResponseModel>> peltAndPellRequest(
      {required PellAndPeltRequest pellAndPeltRequest}) async {
    try {
      await apiService.post(ApiEndPoints.pellAndPeltRequest,
          data: pellAndPeltRequest.toJson());
      return Right(SuccessResponseModel(message: 'peltandpellrequest success'));
    } on DioException catch (e) {
      return Left(Failure(message: e.toString()));
    } catch (e) {
      return Left(Failure(message: e.toString()));
    }
  }

  @override
  Future<Either<Failure, List<PendingPellAndPeltReq>>> pellAndPeltPendingReq(
      {required GetPellAndPeltQuery pendingOrReject}) async {
    try {
      final response = await apiService.get(ApiEndPoints.pellAndPeltpendingReq,
          queryParameters: pendingOrReject.toJson());
      return Right(((response.data as Map<String, dynamic>)['data']
              as List<dynamic>)
          .map((e) => PendingPellAndPeltReq.fromJson(e as Map<String, dynamic>))
          .toList());
    } on DioException catch (e) {
      log('DioException pellAndPeltPendingReq $e');
      return Left(Failure(message: e.message ?? errorMessage));
    } catch (e) {
      log('catch pellAndPeltPendingReq $e');
      return Left(Failure(message: '$e'));
    }
  }

  @override
  Future<Either<Failure, AvailableMsPellAndPelt>>
      availableMsPellAndPelt() async {
    try {
      final response =
          await apiService.get(ApiEndPoints.availableMsPellAndPelt);
      return Right(AvailableMsPellAndPelt.fromJson(
          ((response.data as Map<String, dynamic>)['result'])));
    } on DioException catch (e) {
      return Left(Failure(data: e.toString()));
    } catch (e) {
      return Left(Failure(data: e.toString()));
    }
  }

  @override
  Future<Either<Failure, SuccessResponseModel>> assignMsPellAndPelt(
      {required AssignPellAndPelt assignPellAndPelt}) async {
    try {
      await apiService.post(ApiEndPoints.pellAndPeltRequest,
          data: assignPellAndPelt.toJson());
      return Right(SuccessResponseModel(message: 'peltandpellrequest success'));
    } on DioException catch (e) {
      return Left(Failure(message: e.toString()));
    } catch (e) {
      return Left(Failure(message: e.toString()));
    }
  }

  @override
  Future<Either<Failure, SuccessResponseModel>> msAcceptOrReject(
      {required PellAndPeltAcceptOrReject pellAndPeltAcceptOrReject}) async {
    try {
      log("  ${pellAndPeltAcceptOrReject.toJson()}");
      await apiService.patch(ApiEndPoints.pellAndPeltAcceptOrReject,
          data: pellAndPeltAcceptOrReject.toJson());

      return Right(SuccessResponseModel(
          message: 'pell and pelt accept or reject success'));
    } on DioException catch (e) {
      return Left(Failure(message: e.toString()));
    } catch (e) {
      return Left(Failure(message: e.toString()));
    }
  }
}
