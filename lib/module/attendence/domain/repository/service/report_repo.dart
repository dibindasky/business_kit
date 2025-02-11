import 'package:bizkit/core/model/failure/failure.dart';
import 'package:bizkit/module/attendence/domain/model/attendence/report_model/report_model.dart';
import 'package:dartz/dartz.dart';

abstract class ReportRepo{
  Future<Either<Failure,List<ReportModel>>>fetchReportList({required String reportType});
  Future<Either<Failure,ReportModel>>fetchReportDetail({required String caseId});
}