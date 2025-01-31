import 'package:bizkit/module/attendence/data/service/attendence_service.dart';
import 'package:bizkit/module/attendence/domain/model/pelt_and_pell/own_pelt_and_pell_details/datum.dart';
import 'package:bizkit/module/attendence/domain/repository/service/attendence_repo.dart';
import 'package:get/get.dart';

class PeltAndPellController extends GetxController {
  final AttendenceRepo attendenceService = AttendenceService();
  // Loading
  RxBool peltAndPellLoading = false.obs;

  RxList<PeltAndPellDetails> peltAndPellDetails = <PeltAndPellDetails>[].obs;

  @override
  void onInit() {
    fetchPeltAndPellDetails();
    super.onInit();
  }

  Future<void> fetchPeltAndPellDetails() async {
    peltAndPellLoading.value = true;

    final result = await attendenceService.getOwnPeltAndPellDetails();

    result.fold(
      (failure) {
        peltAndPellLoading.value = false;
      },
      (success) {
        peltAndPellDetails.value = success.data ?? [];
        peltAndPellLoading.value = false;
      },
    );
  }
}
