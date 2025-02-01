import 'package:bizkit/core/model/failure/failure.dart';
import 'package:bizkit/module/attendence/domain/model/pelt_and_pell/own_pelt_and_pell_details/own_pelt_and_pell_details.dart';
import 'package:dartz/dartz.dart';

abstract class PellAndPeltRepo {
  Future<Either<Failure, OwnPeltAndPellDetails>> getOwnPeltAndPellDetails();
}
