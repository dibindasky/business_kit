import 'package:bizkit/core/model/failure/failure.dart';
import 'package:bizkit/module/attendence/domain/model/holiday/get_holiday_query_params/get_holiday_query_params.dart';
import 'package:bizkit/module/attendence/domain/model/holiday/holidays_responce/holidays_responce.dart';
import 'package:dartz/dartz.dart';

abstract class HolidayRepo {
  Future<Either<Failure, HolidaysResponce>> getHolidays(
      {required GetHolidayQueryParams holidayQueryParams});
}
