import 'package:bizkit/module/attendence/data/service/holiday/holiday_service.dart';
import 'package:bizkit/module/attendence/domain/model/holiday/get_holiday_query_params/get_holiday_query_params.dart';
import 'package:bizkit/module/attendence/domain/model/holiday/holidays_responce/holiday.dart';
import 'package:bizkit/module/attendence/domain/repository/service/holiday_repo.dart';
import 'package:get/get.dart';

class HolidayController extends GetxController {
  final HolidayRepo holidayService = HolidayService();

  // Loading indicators
  RxBool isFetchingHolidays = false.obs;
  RxBool isFetchingHolidaysError = false.obs;

  RxList<Holiday> holidays = <Holiday>[].obs;

  DateTime today = DateTime.now();

  Future<void> getHolidays() async {
    if (holidays.isEmpty) {
      isFetchingHolidays.value = true;
      isFetchingHolidaysError.value = false;
    }

    final result = await holidayService.getHolidays(
      holidayQueryParams: GetHolidayQueryParams(
        endDate: '${today.year}-12-31',
        startDate: '${today.year}-01-01',
      ),
    );

    result.fold(
      (failure) {
        isFetchingHolidays.value = false;
        isFetchingHolidaysError.value = true;
      },
      (success) {
        isFetchingHolidays.value = false;
        holidays.value = success.holidays ?? <Holiday>[];
      },
    );
  }
}
