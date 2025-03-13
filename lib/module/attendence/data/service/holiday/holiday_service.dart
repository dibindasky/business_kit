import 'dart:developer';

import 'package:bizkit/core/api_endpoints/api_endpoints.dart';
import 'package:bizkit/core/model/failure/failure.dart';
import 'package:bizkit/module/attendence/domain/model/holiday/get_holiday_query_params/get_holiday_query_params.dart';
import 'package:bizkit/module/attendence/domain/model/holiday/holidays_responce/holidays_responce.dart';
import 'package:bizkit/module/attendence/domain/repository/service/holiday_repo.dart';
import 'package:bizkit/service/api_service/api_service.dart';
import 'package:bizkit/utils/constants/constant.dart';
import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';

class HolidayService implements HolidayRepo {
  final ApiService apiService = ApiService();
  @override
  Future<Either<Failure, HolidaysResponce>> getHolidays(
      {required GetHolidayQueryParams holidayQueryParams}) async {
    try {
      final response = await apiService.get(
        ApiEndPoints.holidays,
        queryParameters: holidayQueryParams.toJson(),
      );

      return Right(HolidaysResponce.fromJson(response.data));
    } on DioException catch (e) {
      log('DioException getHolidays $e');
      return Left(Failure(message: e.message ?? errorMessage));
    } catch (e) {
      log('catch getHolidays $e');
      return Left(Failure(message: '$e'));
    }
  }
}
