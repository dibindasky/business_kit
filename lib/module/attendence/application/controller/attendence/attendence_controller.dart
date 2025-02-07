import 'package:bizkit/module/attendence/application/controller/home/home_controller.dart';
import 'package:bizkit/module/attendence/data/service/attendance/attendence_service.dart';
import 'package:bizkit/module/attendence/domain/model/attendence/attendence_model/attendence_model.dart';
import 'package:bizkit/module/attendence/domain/model/attendence/attendence_responce/attendence_responce.dart';
import 'package:bizkit/module/attendence/domain/model/attendence/attendence_responce/break.dart';
import 'package:bizkit/module/attendence/domain/model/attendence/break_request_model/break_request_model.dart';
import 'package:bizkit/module/attendence/domain/model/attendence/clock_in_model/clock_in_model.dart';
import 'package:bizkit/module/attendence/domain/model/attendence/clock_out_model/clock_out_model.dart';
import 'package:bizkit/module/attendence/domain/repository/service/attendence_repo.dart';
import 'package:bizkit/packages/location/location_service.dart';
import 'package:bizkit/service/secure_storage/flutter_secure_storage.dart';
import 'package:bizkit/utils/constants/colors.dart';
import 'package:bizkit/utils/intl/intl_date_formater.dart';
import 'package:bizkit/utils/snackbar/flutter_toast.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class AttendenceController extends GetxController {
  final AttendenceRepo attendenceService = AttendenceService();

  /// attendence Loading
  RxBool attendenceLoading = false.obs;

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

  /// brak validation form key
  final formkey = GlobalKey<FormState>();

  /// attendence response for a day
  var attendence = AttendenceResponce().obs;

  /// location lat and long for marking attendance and logout
  List<double> location = [];

  /// current location for marking attendance and logout
  RxString currentLocation = ''.obs;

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

  @override
  onInit() {
    super.onInit();
    fetchCurrentLocation();
    fetchTodaysAttendanceHistory();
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

  /// is user clocked in return true
  bool isUserClockIn() => attendence.value.attendance?.loginTime != null;

  /// is user clocked out return true
  bool isUserClockOut() => attendence.value.attendance?.logoutTime != null;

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

  /// fetch current location of the employee for mark attendance
  Future<void> fetchCurrentLocation() async {
    try {
      locationFetchingLoading.value = true;
      final locationService = LocationService();
      final location = await locationService.getLatLong();
      if (location == null) {
        locationFetchingLoading.value = false;
        showCustomToast(
            message: 'Failed to fetch loaction please try again',
            backgroundColor: kred);
        return;
      }
      this.location = location;
      currentLocation.value = await locationService.getAddressFromLatLng(
              location[0], location[1]) ??
          '';
      locationFetchingLoading.value = false;
    } catch (e) {
      showCustomToast(
          message: 'Failed to fetch loaction please try again',
          backgroundColor: kred);
      locationFetchingLoading.value = false;
    }
  }

  /// clock in
  Future<bool?> clockIn() async {
    clockInLoading.value = true;

    bool? clockedIn;

    final result = await attendenceService.clockIn(
        clockIn: ClockInModel(
            loginLocation: location.map((e) => e.toString()).toList()));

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
            logoutLocation: location.map((e) => e.toString()).toList()));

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
      },
    );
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
  // TODO:: returen the total working hours by calculating the login and logout time/
  // TODO:: if user not logged out calculate the time form login to current time
  // TODO:: if user not logged in return '00h 00m'
  String getWorkingHours() {
    return '';
  }

  /// change the dropdown selection for late login and early logout
  void changeRequestSelection(String value) {
    selectedRequestString.value = value;
  }

  /// change the dropdown selection for late login and early logout
  void requestEarlyLateLog() {
    if (earlyLoginLogoutTime.isEmpty || earlyLoginLogoutDate.isEmpty) {
      errorEarlylog.value = true;
    }
    if (reasonFormkey.currentState?.validate() ?? false) {
      errorEarlylog.value = false;
      // TODO : api impl and loader managing
    }
  }
}
