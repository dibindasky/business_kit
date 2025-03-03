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

      return Right(HolidaysResponce.fromJson(holidayResponce));
    } on DioException catch (e) {
      log('DioException getHolidays $e');
      return Left(Failure(message: e.message ?? errorMessage));
    } catch (e) {
      log('catch getHolidays $e');
      return Left(Failure(message: '$e'));
    }
  }

  var holidayResponce = {
    "holidays": [
      {
        "date": "2025-01-26",
        "label": ["Republic Day"],
        "description":
            "A national holiday in India celebrating the adoption of the Constitution."
      },
      {
        "date": "2025-08-15",
        "label": ["Independence Day"],
        "description":
            "India's Independence Day, marking freedom from British rule in 1947."
      },
      {
        "date": "2025-10-02",
        "label": ["Gandhi Jayanti"],
        "description":
            "A day to honor Mahatma Gandhi's birthday and his contributions to India's freedom struggle."
      },
      {
        "date": "2025-12-25",
        "label": ["Christmas"],
        "description":
            "A festival celebrated worldwide, marking the birth of Jesus Christ."
      }
    ]
  };
}
