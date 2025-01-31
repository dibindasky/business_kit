import 'package:bizkit/module/attendence/data/service/attendence_service.dart';
import 'package:bizkit/module/attendence/domain/model/attendence/attendence_model/attendence_model.dart';
import 'package:bizkit/module/attendence/domain/model/attendence/attendence_responce/attendence_responce.dart';
import 'package:bizkit/module/attendence/domain/model/attendence/clock_in_model/clock_in_model.dart';
import 'package:bizkit/module/attendence/domain/model/attendence/clock_out_model/clock_out_model.dart';
import 'package:bizkit/module/attendence/domain/repository/service/attendence_repo.dart';
import 'package:get/get.dart';

class AttendenceController extends GetxController {
  final AttendenceRepo attendenceService = AttendenceService();
  // Loading
  RxBool attendenceLoading = false.obs;
  RxBool clockInLoading = false.obs;
  RxBool clockOutLoading = false.obs;

  var attendence = AttendenceResponce().obs;

  Future<void> clockIn({required ClockInModel clockIn}) async {
    clockInLoading.value = true;

    final result = await attendenceService.clockIn(clockIn: clockIn);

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
