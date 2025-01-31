import 'package:bizkit/core/model/failure/failure.dart';
import 'package:bizkit/module/attendence/domain/model/attendence/attendence_model/attendence_model.dart';
import 'package:bizkit/module/attendence/domain/model/attendence/attendence_responce/attendence_responce.dart';
import 'package:bizkit/module/attendence/domain/model/attendence/clock_in_model/clock_in_model.dart';
import 'package:bizkit/module/attendence/domain/model/attendence/clock_out_model/clock_out_model.dart';
import 'package:bizkit/module/attendence/domain/model/pelt_and_pell/own_pelt_and_pell_details/own_pelt_and_pell_details.dart';
import 'package:bizkit/module/task/domain/model/success_responce/success_responce.dart';
import 'package:dartz/dartz.dart';

abstract class AttendenceRepo {
  Future<Either<Failure, OwnPeltAndPellDetails>> getOwnPeltAndPellDetails();

  Future<Either<Failure, AttendenceResponce>> getAttendence(
      {required AttendenceModel attendenceModel});

  Future<Either<Failure, SuccessResponce>> clockIn(
      {required ClockInModel clockIn});
  Future<Either<Failure, SuccessResponce>> clockOut(
      {required ClockOutModel clockOut});
}
