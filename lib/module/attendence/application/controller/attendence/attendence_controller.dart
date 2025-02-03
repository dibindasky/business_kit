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

  /// break label text controller
  final TextEditingController breakLabelController = TextEditingController();

  /// attendence response for a day
  var attendence = AttendenceResponce().obs;

  /// location lat and long for marking attendance and logout
  List<double> location = [];

  /// current location for marking attendance and logout
  RxString currentLocation = ''.obs;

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
  Future<Break?> isUserOnBreak() async {
    Break? breaks;
    for (var element in attendence.value.attendance?.breaks ?? <Break>[]) {
      if (element.breakInTime != null) {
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
  Future<bool> clockIn() async {
    clockInLoading.value = true;

    bool clockedIn = false;

    final result = await attendenceService.clockIn(
        clockIn: ClockInModel(
            loginLocation: location.map((e) => e.toString()).toList()));

    result.fold(
      (failure) {
        clockInLoading.value = false;
        clockedIn = false;
      },
      (success) {
        clockInLoading.value = false;
        clockedIn = true;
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
      },
      (success) {
        clockOutLoading.value = false;
        clockout = true;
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
      },
    );
  }

  /// mark break out
  Future<void> markBreakOut() async {
    beakOutLoading.value = true;
    final result = await attendenceService.markBreak(
        breakRequestModel:
            BreakRequestModel(label: breakLabelController.text.trim()));
    result.fold((l) {
      beakOutLoading.value = false;
    }, (r) {
      fetchTodaysAttendanceHistory(load: false);
      breakLabelController.text = '';
      beakOutLoading.value = false;
    });
  }

  /// mark break in
  Future<void> markBreakIn({required String id}) async {
    beakOutLoading.value = true;
    final result = await attendenceService.markBreak(
        breakRequestModel: BreakRequestModel(breakId: id));
    result.fold((l) {
      beakOutLoading.value = false;
    }, (r) {
      fetchTodaysAttendanceHistory(load: false);
      beakOutLoading.value = false;
    });
  }
}
