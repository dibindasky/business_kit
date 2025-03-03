import 'package:bizkit/core/model/failure/failure.dart';
import 'package:bizkit/core/model/success_response_model/success_response_model.dart';
import 'package:bizkit/module/attendence/domain/model/attendence/create_report/create_report.dart';
import 'package:bizkit/module/attendence/domain/model/report/admin_side/admin_report_query/admin_report_query.dart';
import 'package:bizkit/module/attendence/domain/model/report/employee_side/report_model/report_model.dart';
import 'package:bizkit/module/attendence/domain/model/report/employee_side/department_report_model/department_report_model.dart';
import 'package:bizkit/module/attendence/domain/model/report/employee_side/report_respond/report_respond.dart';
import 'package:dartz/dartz.dart';

abstract class ReportRepo {
  ///[ employee side ]
  Future<Either<Failure, List<ReportModel>>> fetchReportList(
      {required String reportType});
  Future<Either<Failure, ReportModel>> fetchReportDetail(
      {required String caseId});
  Future<Either<Failure, SuccessResponseModel>> createReport(
      {required CreateReport createReport});
  Future<Either<Failure, DepartmentReportModel>> getReportDepartments(
      {String? branchIdIfAdmin});

  Future<Either<Failure, SuccessResponseModel>> reportRespond(
      {required ReportRespond reportRepond, bool fromAdmin = false});
  Future<Either<Failure, SuccessResponseModel>> reportResolve(
      {required ReportRespond reportResolve});

  ///[ admin side ]
  Future<Either<Failure, List<ReportModel>>> fetchAdminReportList(
      {required AdminReportQuery adminReportQuery});
  Future<Either<Failure, ReportModel>> fetchAdminReportDetail(
      {required AdminReportQuery adminReportQuery});
}
