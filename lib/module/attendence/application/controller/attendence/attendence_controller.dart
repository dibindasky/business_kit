import 'package:bizkit/module/attendence/data/service/attendance/attendence_service.dart';
import 'package:bizkit/module/attendence/domain/model/attendence/attendence_model/attendence_model.dart';
import 'package:bizkit/module/attendence/domain/model/attendence/attendence_responce/attendence_responce.dart';
import 'package:bizkit/module/attendence/domain/model/attendence/clock_in_model/clock_in_model.dart';
import 'package:bizkit/module/attendence/domain/model/attendence/clock_out_model/clock_out_model.dart';
import 'package:bizkit/module/attendence/domain/repository/service/attendence_repo.dart';
import 'package:bizkit/packages/location/location_service.dart';
import 'package:bizkit/service/secure_storage/flutter_secure_storage.dart';
import 'package:bizkit/utils/constants/colors.dart';
import 'package:bizkit/utils/intl/intl_date_formater.dart';
import 'package:bizkit/utils/snackbar/flutter_toast.dart';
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
  fetchTodaysAttendanceHistory() async {
    final date = DateTimeFormater.dateTimeFormat(DateTime.now());
    fetchAttendence(
      attendenceModel: AttendenceModel(
        employeeId: await SecureStorage.getEmpId(),
        fromDate: date,
        toDate: date,
      ),
    );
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
  Future<void> clockIn() async {
    clockInLoading.value = true;

    /// check clock in and add bool to return

    final result = await attendenceService.clockIn(
        clockIn: ClockInModel(
            loginLocation: location.map((e) => e.toString()).toList()));

    result.fold(
      (failure) {
        clockInLoading.value = false;
      },
      (success) {
        clockInLoading.value = false;
      },
    );
  }

  Future<void> clockOut({required ClockOutModel clockOut}) async {
    clockOutLoading.value = true;

    final result = await attendenceService.clockOut(clockOut: clockOut);

    result.fold(
      (failure) {
        clockOutLoading.value = false;
      },
      (success) {
        clockOutLoading.value = false;
      },
    );
  }

  Future<void> fetchAttendence(
      {required AttendenceModel attendenceModel}) async {
    attendenceLoading.value = true;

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
}
