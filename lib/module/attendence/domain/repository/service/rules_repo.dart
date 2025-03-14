import 'package:bizkit/core/model/failure/failure.dart';
import 'package:bizkit/module/attendence/domain/model/rules/rules.dart';
import 'package:dartz/dartz.dart';

abstract class RulesRepo {
  Future<Either<Failure, Rules>> getRules();
}
