import 'package:bizkit/core/api_endpoints/api_endpoints.dart';
import 'package:bizkit/core/model/failure/failure.dart';
import 'package:bizkit/module/attendence/domain/model/rules/rules.dart';
import 'package:bizkit/module/attendence/domain/repository/service/rules_repo.dart';
import 'package:bizkit/service/api_service/api_service.dart';
import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';

class RulesService extends RulesRepo {
  final ApiService apiService = ApiService();
  @override
  Future<Either<Failure, Rules>> getRules() async {
    try {
      final response = await apiService.get(ApiEndPoints.getRules);
      return Right(Rules.fromJson(response.data));
    } on DioException catch (e) {
      return Left(Failure(message: e.toString()));
    } catch (e) {
      return Left(Failure(message: e.toString()));
    }
  }
}
