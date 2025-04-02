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

  /// list of holidays of orginisations
  RxList<Holiday> holidays = <Holiday>[].obs;

  /// lsit of all holidays for search and sort
  RxList<Holiday> sortedHolidays = <Holiday>[].obs;

  DateTime today = DateTime.now();

  Future<void> getHolidays() async {
      print('getHolidayInDateRange => getHolidays');
    // if (holidays.isEmpty) {
    isFetchingHolidays.value = true;
    isFetchingHolidaysError.value = false;
    // }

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

  void getHolidayInDateRange({DateTime? start, DateTime? end}) {
    print('getHolidayInDateRange =>${start?.day}  ${end?.day}');
    if (start == null || end == null) {
      start = DateTime(today.year, today.month, 1);
      end = DateTime(today.month == 12 ? today.year + 1 : today.year,
          today.month == 12 ? 1 : today.month + 1, 1);
    }
    start = start.subtract(const Duration(days: 1));
    end = end.add(const Duration(days: 1));
    List<Holiday> temp = [];
    for (var holiday in holidays) {
      DateTime? date = DateTime.tryParse(holiday.date ?? '');
      if (date == null) continue;
      if (date.isAfter(start) && date.isBefore(end)) {
        temp.add(holiday);
      }
    }
    sortedHolidays.value = temp;
  }
}
