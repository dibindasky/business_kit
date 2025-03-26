import 'dart:developer';

import 'package:bizkit/core/api_endpoints/api_endpoints.dart';
import 'package:bizkit/core/model/failure/failure.dart';
import 'package:bizkit/core/model/pagination_query/pagination_query.dart';
import 'package:bizkit/core/model/success_response_model/success_response_model.dart';
import 'package:bizkit/module/attendence/domain/model/leaves/leave_approve_or_reject/leave_approve_or_reject.dart';
import 'package:bizkit/module/attendence/domain/model/leaves/leave_cancel_model/leave_cancel_model.dart';
import 'package:bizkit/module/attendence/domain/model/leaves/leave_request_model/leave_request_model.dart';
import 'package:bizkit/module/attendence/domain/model/leaves/leave_request_success_responce/leave_request_success_responce.dart';
import 'package:bizkit/module/attendence/domain/model/leaves/leaves_filter_model/leaves_filter_model.dart';
import 'package:bizkit/module/attendence/domain/model/leaves/leaves_responce/leaves_responce.dart';
import 'package:bizkit/module/attendence/domain/repository/service/leave_repo.dart';
import 'package:bizkit/module/task/domain/model/success_responce/success_responce.dart';
import 'package:bizkit/service/api_service/api_service.dart';
import 'package:bizkit/utils/constants/constant.dart';
import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';

class LeaveService implements LeaveRepo {
  final ApiService apiService = ApiService();
  @override
  Future<Either<Failure, LeavesResponce>> getLeaveRequests({
    required LeavesFilterModel leavesFilter,
    PaginationQuery? paginationQuery,
  }) async {
    try {
      // Merge both models' query parameters
      final Map<String, dynamic> mergedQueryParams = {
        ...leavesFilter.toJson(),
        ...(paginationQuery?.toJson() ?? {}),
      };

      log('Merged Query Parameters ==> $mergedQueryParams');

      final response = await apiService.get(
        ApiEndPoints.leave,
        queryParameters: mergedQueryParams,
      );

      return Right(LeavesResponce.fromJson(response.data));
    } on DioException catch (e) {
      log('DioException getLeaveRequests $e');
      if (e.response?.statusCode == 404 &&
          e.response?.data["error"] == "No requests found") {
        return Right(LeavesResponce());
      }
      return Left(Failure(message: e.message ?? errorMessage));
    } catch (e) {
      log('catch getLeaveRequests $e');
      return Left(Failure(message: '$e'));
    }
  }

  @override
  Future<Either<Failure, SuccessResponseModel>> getLeaveStatus() async {
    try {
      final response = await apiService.post(ApiEndPoints.leaveStatus);

      final data = response.data as Map<String, dynamic>?;
      return Right(SuccessResponseModel(
          data: data?['leave_stats'] as Map<String, dynamic>?));
    } on DioException catch (e) {
      log('DioException getLeaveStatus $e');
      return Left(Failure(message: e.message ?? errorMessage));
    } catch (e) {
      log('catch getLeaveStatus $e');
      return Left(Failure(message: '$e'));
    }
  }

  @override
  Future<Either<Failure, SuccessResponce>> leaveCancel(
      {required LeaveCancelModel leaveCancelModel}) async {
    try {
      final response = await apiService.delete(
        ApiEndPoints.leave,
        data: leaveCancelModel.toJson(),
      );

      return Right(SuccessResponce.fromJson(response.data));
    } on DioException catch (e) {
      log('DioException leaveCancel $e');
      return Left(Failure(message: e.message ?? errorMessage));
    } catch (e) {
      log('catch leaveCancel $e');
      return Left(Failure(message: '$e'));
    }
  }

  @override
  Future<Either<Failure, LeaveRequestSuccessResponce>> leaveRequest(
      {required LeaveRequestModel leaveRequestModel}) async {
    try {
      final response = await apiService.post(
        ApiEndPoints.leave,
        data: leaveRequestModel.toJson(),
      );

      return Right(LeaveRequestSuccessResponce.fromJson(response.data));
    } on DioException catch (e) {
      log('DioException leaveRequest $e');
      if (e.response?.statusCode == 400) {
        try {
          final data = e.response?.data as Map<String, dynamic>?;
          return Left(Failure(
              message: (data?['error'] as String?) ?? errorMessage,
              data: (data?['conflicting_dates'] as List?) ?? []));
        } catch (er) {
          return Left(Failure(message: e.message ?? errorMessage));
        }
      }
      return Left(Failure(message: e.message ?? errorMessage));
    } catch (e) {
      log('catch leaveRequest $e');
      return Left(Failure(message: '$e'));
    }
  }

  @override
  Future<Either<Failure, SuccessResponce>> leaveApproveOrReject(
      {required LeaveApproveOrReject leaveApproveOrReject}) async {
    try {
      final response = await apiService.patch(
        ApiEndPoints.leave,
        data: leaveApproveOrReject.toJson(),
      );

      return Right(SuccessResponce.fromJson(response.data));
    } on DioException catch (e) {
      log('DioException leaveApproveOrReject $e');
      return Left(Failure(message: e.message ?? errorMessage));
    } catch (e) {
      log('catch leaveApproveOrReject $e');
      return Left(Failure(message: '$e'));
    }
  }
}
