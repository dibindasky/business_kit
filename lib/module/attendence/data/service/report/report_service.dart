import 'dart:developer';

import 'package:bizkit/core/api_endpoints/api_endpoints.dart';
import 'package:bizkit/core/model/failure/failure.dart';
import 'package:bizkit/core/model/success_response_model/success_response_model.dart';
import 'package:bizkit/module/attendence/domain/model/attendence/create_report/create_report.dart';
import 'package:bizkit/module/attendence/domain/model/attendence/create_report/document.dart';
import 'package:bizkit/module/attendence/domain/model/report/admin_side/admin_report_query/admin_report_query.dart';
import 'package:bizkit/module/attendence/domain/model/report/employee_side/report_model/report_model.dart';
import 'package:bizkit/module/attendence/domain/model/report/employee_side/department_report_model/department_report_model.dart';
import 'package:bizkit/module/attendence/domain/model/report/employee_side/report_respond/report_respond.dart';
import 'package:bizkit/module/attendence/domain/repository/service/report_repo.dart';
import 'package:bizkit/service/api_service/api_service.dart';
import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';

class ReportService implements ReportRepo {
  final ApiService apiService = ApiService();
  @override
  Future<Either<Failure, List<ReportModel>>> fetchReportList(
      {required String reportType}) async {
    try {
      final response = await apiService
          .get(ApiEndPoints.getReportList, data: {"report_type": reportType});
      return Right(
          ((response.data as Map<String, dynamic>)['cases'] as List<dynamic>)
              .map((e) => ReportModel.fromJson(e as Map<String, dynamic>))
              .toList());
    } on DioException catch (e) {
      return Left(Failure(message: e.toString()));
    } catch (e) {
      return Left(Failure(message: e.toString()));
    }
  }

  @override
  Future<Either<Failure, ReportModel>> fetchReportDetail(
      {required String caseId}) async {
    try {
      final response = await apiService
          .get(ApiEndPoints.getReportDetail, data: {"case_id": caseId});
      return Right(ReportModel.fromJson(
          (response.data as Map<String, dynamic>)['case']));
    } on DioException catch (e) {
      return Left(Failure(message: e.toString()));
    } catch (e) {
      return Left(Failure(message: e.toString()));
    }
  }

  @override
  Future<Either<Failure, SuccessResponseModel>> createReport(
      {required CreateReport createReport}) async {
    try {
      // for(var data in createReport.documents as List<Document>??[]){
      //   log(data)
      // }
      await apiService.post(ApiEndPoints.createReport,
          data: createReport.toJson());
      return Right(SuccessResponseModel(data: 'create report successfull'));
    } on DioException catch (e) {
      return Left(Failure(message: e.toString()));
    } catch (e) {
      return Left(Failure(message: e.toString()));
    }
  }

  @override
  Future<Either<Failure, DepartmentReportModel>> getReportDepartments(
      {String? branchIdIfAdmin}) async {
    try {
      final Response response;
      if (branchIdIfAdmin?.isNotEmpty ?? false) {
        response = await apiService.get(ApiEndPoints.getReportDepartments,
            data: {"branch_id": branchIdIfAdmin});
      } else {
        response = await apiService.get(ApiEndPoints.getReportDepartments);
      }
      return Right(DepartmentReportModel.fromJson(response.data));
    } on DioException catch (e) {
      return Left(Failure(message: e.toString()));
    } catch (e) {
      return Left(Failure(message: e.toString()));
    }
  }

  @override
  Future<Either<Failure, SuccessResponseModel>> reportRespond(
      {required ReportRespond reportRepond, bool fromAdmin = false}) async {
    try {
      await apiService.patch(
          fromAdmin
              ? ApiEndPoints.organizationReportRespond
              : ApiEndPoints.reportRespond,
          data: reportRepond.toJson());
      return Right(SuccessResponseModel(data: 'report respond successfull'));
    } on DioException catch (e) {
      return Left(Failure(message: e.toString()));
    } catch (e) {
      return Left(Failure(message: e.toString()));
    }
  }

  @override
  Future<Either<Failure, SuccessResponseModel>> reportResolve(
      {required ReportRespond reportResolve}) async {
    try {
      await apiService.patch(ApiEndPoints.reportRespond,
          data: reportResolve.toJson());
      return Right(SuccessResponseModel(data: 'report respond successfull'));
    } on DioException catch (e) {
      return Left(Failure(message: e.toString()));
    } catch (e) {
      return Left(Failure(message: e.toString()));
    }
  }

  @override
  Future<Either<Failure, ReportModel>> fetchAdminReportDetail(
      {required AdminReportQuery adminReportQuery}) async {
    try {
      final response = await apiService.get(
          ApiEndPoints.organizationReportDetail,
          queryParameters: adminReportQuery.toJson());
      return Right(ReportModel.fromJson(
          (response.data as Map<String, dynamic>)['case']));
    } on DioException catch (e) {
      return Left(Failure(message: e.toString()));
    } catch (e) {
      return Left(Failure(message: e.toString()));
    }
  }

  @override
  Future<Either<Failure, List<ReportModel>>> fetchAdminReportList(
      {required AdminReportQuery adminReportQuery}) async {
    try {
      final response = await apiService.get(ApiEndPoints.organizationReportList,
          queryParameters: adminReportQuery.toJson());
      return Right(
          ((response.data as Map<String, dynamic>)['cases'] as List<dynamic>)
              .map((e) => ReportModel.fromJson(e as Map<String, dynamic>))
              .toList());
    } on DioException catch (e) {
      return Left(Failure(message: e.toString()));
    } catch (e) {
      return Left(Failure(message: e.toString()));
    }
  }
}
