import 'dart:developer';

import 'package:bizkit/core/api_endpoints/api_endpoints.dart';
import 'package:bizkit/core/model/failure/failure.dart';
import 'package:bizkit/module/attendence/domain/model/pelt_and_pell/own_pelt_and_pell_details/own_pelt_and_pell_details.dart';
import 'package:bizkit/module/attendence/domain/repository/service/pell_and_pelt_repo.dart';
import 'package:bizkit/service/api_service/api_service.dart';
import 'package:bizkit/utils/constants/constant.dart';
import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';

class PellAndPeltService implements PellAndPeltRepo {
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
}
