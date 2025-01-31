import 'package:bizkit/module/attendence/data/service/attendence_service.dart';
import 'package:bizkit/module/attendence/domain/model/attendence/attendence_model/attendence_model.dart';
import 'package:bizkit/module/attendence/domain/model/attendence/attendence_responce/attendence_responce.dart';
import 'package:bizkit/module/attendence/domain/repository/service/attendence_repo.dart';
import 'package:get/get.dart';

class AttendenceController extends GetxController {
  final AttendenceRepo attendenceService = AttendenceService();
  // Loading
  RxBool attendenceLoading = false.obs;

  var attendence = AttendenceResponce().obs;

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
