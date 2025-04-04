import 'dart:async';

import 'package:bizkit/module/attendence/application/controller/home/home_controller.dart';
import 'package:bizkit/module/attendence/application/controller/leave/leave_controller.dart';
import 'package:bizkit/module/attendence/data/service/attendance/attendence_service.dart';
import 'package:bizkit/module/attendence/domain/model/attendence/attendence_model/attendence_model.dart';
import 'package:bizkit/module/attendence/domain/model/attendence/attendence_responce/attendence_responce.dart';
import 'package:bizkit/module/attendence/domain/model/attendence/attendence_responce/break.dart';
import 'package:bizkit/module/attendence/domain/model/attendence/attendence_responce/attendance_record.dart';
import 'package:bizkit/module/attendence/domain/model/attendence/break_request_model/break_request_model.dart';
import 'package:bizkit/module/attendence/domain/model/attendence/clock_in_model/clock_in_model.dart';
import 'package:bizkit/module/attendence/domain/model/attendence/clock_out_model/clock_out_model.dart';
import 'package:bizkit/module/attendence/domain/model/attendence/early_late_log_request/early_late_log_request.dart';
import 'package:bizkit/module/attendence/domain/model/leaves/leaves_responce/request.dart';
import 'package:bizkit/module/attendence/domain/repository/service/attendence_repo.dart';
import 'package:bizkit/packages/location/location_service.dart';
import 'package:bizkit/service/secure_storage/flutter_secure_storage.dart';
import 'package:bizkit/utils/constants/colors.dart';
import 'package:bizkit/utils/intl/intl_date_formater.dart';
import 'package:bizkit/utils/snackbar/flutter_toast.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:go_router/go_router.dart';

class AttendenceController extends GetxController {
  final AttendenceRepo attendenceService = AttendenceService();

  /// attendence Loading
  RxBool attendenceLoading = false.obs;

  /// timeSheet Loading
  RxBool timeSheetLoading = false.obs;

  /// clock in loading
  RxBool clockInLoading = false.obs;

  /// clock out loading
  RxBool clockOutLoading = false.obs;

  /// location fetching loading
  RxBool locationFetchingLoading = false.obs;

  /// brek out loading
  RxBool beakOutLoading = false.obs;

  /// break in id for loading
  RxString breakInLoadingId = ''.obs;

  /// break label text controller
  final TextEditingController breakLabelController = TextEditingController();

  /// late logitn clockin text controller
  final TextEditingController lateReasonClockinController =
      TextEditingController();

  /// brak validation form key
  final formkey = GlobalKey<FormState>();

  /// attendence response for a day
  var attendence = AttendenceResponce().obs;

  /// attendence response with date as key and [AttendenceResponce] as value
  RxMap<String, Rx<AttendenceResponce>> attendenceList =
      <String, Rx<AttendenceResponce>>{}.obs;

  /// leave list for the days
  RxMap<String, RxList<Request>> leaveList = <String, RxList<Request>>{}.obs;

  /// location lat and long for marking attendance and logout
  List<double> location = [];

  /// current location for marking attendance and logout
  RxString currentLocation = ''.obs;

  DateTime lastLocationFetchTime = DateTime.now();

  /// for sorting time sheet
  List<String> timeSheetSortOptions = <String>[
    'Last Week',
    'Last Month',
    'Last Two Month',
  ];

  /// selected Time sheet Sort option from [timeSheetSortOptions]
  RxString selectedTimeSheetSortOption = 'Last Week'.obs;

  /// work Modes
  RxList<String> workModes = <String>[].obs;

  /// selected workMode form [workModes]
  RxString selectedWorkMode = ''.obs;

  /// [selectedWorkMode] not selected from [workModes] error
  RxBool selectedWorkModeError = false.obs;

  /// date time sheet loading
  RxBool timeSheetCalenderLoader = false.obs;

  /// early logout login dropdown items
  List<String> logInoutRequests = <String>['Early Logout', 'Late Login'];

  /// selected request status
  RxString selectedRequestString = 'Early Logout'.obs;

  /// early logout login date
  RxString earlyLoginLogoutDate = ''.obs;

  /// early logout login time
  RxString earlyLoginLogoutTime = ''.obs;

  /// early logout login reason controller
  final TextEditingController earlyLoginLogoutReasonController =
      TextEditingController();

  /// early logout login reason controller
  final TextEditingController earlyLoginLogoutDateController =
      TextEditingController();

  /// reason for eraly or late validation form key
  final reasonFormkey = GlobalKey<FormState>();

  /// show error for early or late log requests
  RxBool errorEarlylog = false.obs;

  /// loading for early or late log request
  RxBool earlylogLoading = false.obs;

  /// current working hour
  RxString workingHours = '00:00'.obs;

  /// selected date for time sheet
  Rx<DateTime> selectedDate = DateTime.now().obs;

  /// selected date range for attendance timesheet
  Rx<DateTime> firstDate =
          DateTime.now().subtract(const Duration(days: 30)).obs,
      lastDate = DateTime.now().obs;

  @override
  onInit() {
    super.onInit();
    fetchCurrentLocation();
    fetchTodaysAttendanceHistory();
    _calculateWorkingHours();
  }

  /// calculate working hours
  void _calculateWorkingHours() {
    Timer.periodic(const Duration(minutes: 1), (_) {
      getWorkingHours();
    });
  }

  /// fetch todays attendaence for inatial view
  Future<void> fetchTodaysAttendanceHistory({bool load = true}) async {
    final date = DateTimeFormater.dateTimeFormat(DateTime.now());
    fetchAttendence(
      attendenceModel: AttendenceModel(
        employeeId: await SecureStorage.getEmpId(),
        fromDate: date,
        toDate: date,
      ),
      load: load,
    );
  }

  /// fetch atedndance with the given date range
  Future<void> fetchAttendence(
      {required AttendenceModel attendenceModel, bool load = true}) async {
    attendenceLoading.value = load;

    final result =
        await attendenceService.getAttendence(attendenceModel: attendenceModel);

    result.fold(
      (failure) {
        attendenceLoading.value = false;
      },
      (success) {
        attendence.value = success;
        attendenceLoading.value = false;
        earlyLoginLogoutDate.value = success.date ?? '';
        // change home page buttons positions
        final controller = Get.find<AttendenceHomeConroller>();
        if (isUserOnBreak() != null) {
          if (controller.alignments.first == Alignment.centerLeft) {
            controller.alignments.value = [
              Alignment.center,
              Alignment.centerLeft,
              Alignment.centerRight
            ];
          }
        } else {
          controller.alignments.value = [
            Alignment.centerLeft,
            Alignment.center,
            Alignment.centerRight
          ];
        }
        getWorkingHours();
      },
    );
  }

  /// change date selection
  void handleDateSelection(DateTime date) async {
    selectedDate.value = date;
    if (attendenceList[DateTimeFormater.dateTimeFormat(date)] != null) {
      final sendDate = DateTimeFormater.dateTimeFormat(date);
      fetchTimeSheet(
        attendenceModel: AttendenceModel(
            employeeId: await SecureStorage.getEmpId(),
            toDate: sendDate,
            fromDate: sendDate),
      );
    }
  }

  void changeSortSelectionTimeSheet(String? value) async {
    if (value == null) return;
    timeSheetCalenderLoader.value = true;
    Timer(const Duration(milliseconds: 300), () {
      timeSheetCalenderLoader.value = false;
    });
    selectedTimeSheetSortOption.value = value;
    lastDate.value = DateTime.now().add(const Duration(days: 1));
    AttendenceModel model = AttendenceModel(
        employeeId: await SecureStorage.getEmpId(),
        toDate: DateTimeFormater.dateTimeFormat(lastDate.value));
    switch (value) {
      case 'Last Week':
        model.page = 1;
        model.pageSize = 10;
        firstDate.value = DateTime.now().subtract(const Duration(days: 6));
        model.fromDate = DateTimeFormater.dateTimeFormat(firstDate.value);
        fetchTimeSheet(attendenceModel: model);
        break;
      case 'Last Month':
        model.page = 1;
        model.pageSize = 30;
        firstDate.value = DateTime.now().subtract(const Duration(days: 30));
        model.fromDate = DateTimeFormater.dateTimeFormat(firstDate.value);
        fetchTimeSheet(attendenceModel: model);
        break;
      case 'Last Two Month':
        model.page = 1;
        model.pageSize = 60;
        firstDate.value = DateTime.now().subtract(const Duration(days: 60));
        model.fromDate = DateTimeFormater.dateTimeFormat(firstDate.value);
        fetchTimeSheet(attendenceModel: model);
        break;
      default:
    }
    fetchLeaveList(firstDate: model.fromDate ?? '', toDate: model.toDate ?? '');
  }

  /// fetch the leaves in the given date range for time sheet
  Future<void> fetchLeaveList(
      {required String firstDate, required String toDate}) async {
    leaveList.value = <String, RxList<Request>>{};
    final data = await Get.find<LeaveController>()
        .getAllLeaveInDateRange(fromDate: firstDate, toDate: toDate);
    for (Request e in data) {
      if (e.customDates != null && e.customDates!.isNotEmpty) {
        for (String date in e.customDates!) {
          if (leaveList[date] == null) {
            leaveList[date] = <Request>[].obs;
          }
          leaveList[date] = [...leaveList[date]!, e].obs;
        }
      } else if (e.fromDate != null && e.toDate != null) {
        DateTime startDate = DateTime.parse(e.fromDate!);
        DateTime endDate = DateTime.parse(e.toDate!);

        for (var date = startDate;
            date.isBefore(endDate.add(const Duration(days: 1)));
            date = date.add(const Duration(days: 1))) {
          final d = DateTimeFormater.getDateByDayMonthYear(date.toString());
          if (leaveList[d] == null) {
            leaveList[d] = <Request>[].obs;
          }
          leaveList[d]!.add(e);
        }
      }
    }
  }

  /// fetch atedndance with the given date range
  Future<void> fetchTimeSheet(
      {required AttendenceModel attendenceModel, bool load = true}) async {
    timeSheetLoading.value = load;

    final result = await attendenceService.getAttendenceList(
        attendenceModel: attendenceModel);

    result.fold(
      (failure) {
        timeSheetLoading.value = false;
      },
      (success) {
        for (AttendenceResponce data in success) {
          attendenceList[data.date ?? ''] = data.obs;
        }
        timeSheetLoading.value = false;
      },
    );
  }

  /// is user clocked in return true
  bool isUserClockIn() {
    if (attendence.value.attendance?.attendaceRecord?.isEmpty ?? true) {
      return false;
    }
    for (var element in attendence.value.attendance?.attendaceRecord ??
        <AttendanceRecord>[]) {
      if (element.loginTime != null && element.logoutTime == null) {
        return true;
      }
    }
    return false;
  }

  /// is user clocked out return true
  bool isUserClockOut() {
    for (var element in attendence.value.attendance?.attendaceRecord ??
        <AttendanceRecord>[]) {
      if (element.loginTime != null && element.logoutTime == null) {
        return false;
      }
    }
    return true;
  }

  /// is user on break return break id
  Break? isUserOnBreak() {
    Break? breaks;
    for (var element in attendence.value.attendance?.breaks ?? <Break>[]) {
      if (element.breakInTime == null) {
        breaks = element;
        break;
      }
    }
    return breaks;
  }

  Future<String> getcurrentLocation() async {
    if (currentLocation.isEmpty ||
        lastLocationFetchTime
            .add(const Duration(minutes: 5))
            .isAfter(DateTime.now())) {
      return await fetchCurrentLocation();
    }
    return currentLocation.value;
  }

  /// fetch current location of the employee for mark attendance
  Future<String> fetchCurrentLocation() async {
    try {
      locationFetchingLoading.value = true;
      final locationService = LocationService();
      final location = await locationService.getLatLong();
      if (location == null) {
        locationFetchingLoading.value = false;
        // showCustomToast(
        //     message: 'Failed to fetch loaction please try again',
        //     backgroundColor: kred);
        return '';
      }
      this.location = location;
      currentLocation.value = await locationService.getAddressFromLatLng(
              location[0], location[1]) ??
          '';
      lastLocationFetchTime = DateTime.now();
      Timer(const Duration(minutes: 5), () {
        currentLocation.value = '';
      });
      locationFetchingLoading.value = false;
    } catch (e) {
      // showCustomToast(
      //     message: 'Failed to fetch loaction please try again',
      //     backgroundColor: kred);
      locationFetchingLoading.value = false;
    }
    return currentLocation.value;
  }

  /// change the dropdown selection for work mode
  void changeWorkModeSelection(String value, {List<String>? modes}) {
    selectedWorkMode.value = value;
    if (value.isNotEmpty) {
      selectedWorkModeError.value = false;
    }
    if (modes != null) {
      if (!modes.contains(value)) {
        modes.add(value);
      }
      workModes.value = modes;
    }
  }

  /// clock in
  Future<bool?> clockIn() async {
    clockInLoading.value = true;

    bool? clockedIn;

    final result = await attendenceService.clockIn(
        clockIn: ClockInModel(
      loginLocation: location.map((e) => e.toString()).toList(),
      selectedWorkMode: selectedWorkMode.value,
      locationString: await getcurrentLocation(),
      lateLoginReason: lateReasonClockinController.text.trim(),
    ));

    result.fold(
      (failure) {
        clockInLoading.value = false;
        if ((failure.message ?? '').contains('Invalid login location')) {
          clockedIn = false;
        }

        showCustomToast(
            message:
                failure.message ?? 'Failed to mark Clock-In, please try again',
            backgroundColor: kred);
      },
      (success) {
        clockInLoading.value = false;
        clockedIn = true;
        showCustomToast(
            message: success.message ?? 'Clock-In Successful',
            backgroundColor: kgreen);
        fetchTodaysAttendanceHistory();
      },
    );
    return clockedIn;
  }

  /// clock out
  Future<bool> clockOut() async {
    clockOutLoading.value = true;
    bool clockout = false;

    final result = await attendenceService.clockOut(
        clockOut: ClockOutModel(
            logoutLocation: location.map((e) => e.toString()).toList(),
            loginId: attendence.value.attendance?.attendaceRecord?.last.loginId,
            logoutLocationString: await getcurrentLocation()));

    result.fold(
      (failure) {
        clockOutLoading.value = false;
        clockout = false;
        showCustomToast(
            message:
                failure.message ?? 'Failed to mark Clock-Out, please try again',
            backgroundColor: kred);
      },
      (success) {
        clockOutLoading.value = false;
        clockout = true;
        fetchTodaysAttendanceHistory();
      },
    );
    return clockout;
  }

  /// mark break out
  Future<bool?> markBreakOut(String? modeOfBreak) async {
    bool? mark;
    if (modeOfBreak == null) {
      showCustomToast(message: 'Choose a break type', backgroundColor: kred);
      return mark;
    }
    if (modeOfBreak == 'Other' &&
        !(formkey.currentState?.validate() ?? false)) {
      return mark;
    }
    beakOutLoading.value = true;
    final result = await attendenceService.markBreak(
        breakRequestModel: BreakRequestModel(
            label: modeOfBreak == 'Other'
                ? breakLabelController.text.trim()
                : modeOfBreak));
    result.fold((l) {
      beakOutLoading.value = false;
      mark = false;
      showCustomToast(
          message: l.message ?? 'Failed to mark break, please try again',
          backgroundColor: kred);
    }, (r) {
      mark = true;
      fetchTodaysAttendanceHistory(load: false);
      breakLabelController.text = '';
      beakOutLoading.value = false;
      showCustomToast(
          message: 'Break marked Successfully', backgroundColor: kgreen);
    });
    return mark;
  }

  /// mark break in
  Future<void> markBreakIn({String? id}) async {
    beakOutLoading.value = true;
    breakInLoadingId.value = id ?? isUserOnBreak()!.id ?? '';
    final result = await attendenceService.markBreak(
        breakRequestModel: BreakRequestModel(breakId: breakInLoadingId.value));
    result.fold((l) {
      beakOutLoading.value = false;
      showCustomToast(
          message: l.message ?? 'Failed to mark break-in, please try again',
          backgroundColor: kred);
    }, (r) {
      fetchTodaysAttendanceHistory(load: false);
      beakOutLoading.value = false;
      showCustomToast(
          message: 'Break-In marked Successfully', backgroundColor: kgreen);
    });
    breakInLoadingId.value = '';
  }

  /// get the working hours
  String getWorkingHours() {
    workingHours.value = '00:00';
    final attendance = attendence.value.attendance;
    if (attendance?.attendaceRecord?.isNotEmpty ?? false) {
      Duration totalDuration = Duration.zero;
      for (var record in attendance?.attendaceRecord ?? <AttendanceRecord>[]) {
        if (record.loginTime != null) {
          final loginDateTime = getDateTimeFromDateAndTimeString(
              attendance?.date ?? '', record.loginTime!);
          final logoutDateTime = record.logoutTime != null
              ? getDateTimeFromDateAndTimeString(
                  attendance?.date ?? '', record.logoutTime!)
              : DateTime.now();
          if (loginDateTime != null && logoutDateTime != null) {
            totalDuration += logoutDateTime.difference(loginDateTime);
          }
        }
      }
      final hours = totalDuration.inHours.toString().padLeft(2, '0');
      final minutes = (totalDuration.inMinutes % 60).toString().padLeft(2, '0');
      workingHours.value = '$hours:$minutes';
    } else {
      workingHours.value = '00:00';
    }
    return workingHours.value;
  }

  /// change the dropdown selection for late login and early logout
  void changeRequestSelection(String value) {
    selectedRequestString.value = value;
  }

  /// return [DateTime] form [date] "YYYY-MM-DD" and [time] "HH:MM"
  DateTime? getDateTimeFromDateAndTimeString(String date, String time) {
    try {
      final dateParts = date.split('-');
      final timeParts = time.split(':');
      if (dateParts.length != 3 || timeParts.length != 2) {
        return null;
      }

      final year = int.tryParse(dateParts[0]);
      final month = int.tryParse(dateParts[1]);
      final day = int.tryParse(dateParts[2]);
      final hour = int.tryParse(timeParts[0]);
      final minute = int.tryParse(timeParts[1]);

      if ([year, month, day, hour, minute].contains(null)) {
        return null;
      }
      return DateTime(year!, month!, day!, hour!, minute!);
    } catch (e) {
      return null;
    }
  }

  /// clear the fieds of early or late log popup
  void clearEarlyLateLogFields() {
    earlyLoginLogoutDate.value = '';
    earlyLoginLogoutTime.value = '';
    earlyLoginLogoutReasonController.text = '';
  }

  /// change the dropdown selection for late login and early logout
  Future<void> requestEarlyLateLog(BuildContext context) async {
    if (earlylogLoading.value) return;
    if (earlyLoginLogoutTime.isEmpty || earlyLoginLogoutDate.isEmpty) {
      errorEarlylog.value = true;
    }
    if (reasonFormkey.currentState?.validate() ?? false) {
      if (errorEarlylog.value) return;
      earlylogLoading.value = true;
      errorEarlylog.value = false;
      final utcTime = DateTimeFormater.convertLocalToHHMMutc(
          getDateTimeFromDateAndTimeString(
              earlyLoginLogoutDate.value, earlyLoginLogoutTime.value));
      final loginReq = selectedRequestString.value == logInoutRequests.first;
      final result = await attendenceService.earlyLateLogRequest(
        earlyLateLog: EarlyLateLogRequest(
          date: earlyLoginLogoutDate.value,
          reason: earlyLoginLogoutReasonController.text.trim(),
          loginTime: !loginReq ? utcTime : null,
          logoutTime: loginReq ? utcTime : null,
        ),
      );
      result.fold((l) {
        showCustomToast(
            message: l.message ?? 'Failed to request please try again',
            backgroundColor: kred);
      }, (r) {
        showCustomToast(
            message: r.message ?? 'Request submitted successfully',
            backgroundColor: kgreen);
        GoRouter.of(context).pop();
        clearEarlyLateLogFields();
      });
      earlylogLoading.value = false;
    }
  }
}
