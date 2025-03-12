import 'package:bizkit/module/attendence/application/controller/attendence/attendence_controller.dart';
import 'package:bizkit/module/attendence/data/service/pell_and_pelt/pell_and_pelt_service.dart';
import 'package:bizkit/module/attendence/domain/model/pelt_and_pell/own_pelt_and_pell_details/pell_and_pelt_details.dart';
import 'package:bizkit/module/attendence/domain/model/pelt_and_pell/pell_and_pelt_request/pell_and_pelt_request.dart';
import 'package:bizkit/module/attendence/domain/model/pelt_and_pell/pending_pell_and_pelt_req/pending_pell_and_pelt_req.dart';
import 'package:bizkit/module/attendence/domain/repository/service/pell_and_pelt_repo.dart';
import 'package:bizkit/packages/location/location_service.dart';
import 'package:bizkit/utils/intl/intl_date_formater.dart';
import 'package:bizkit/utils/snackbar/flutter_toast.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:go_router/go_router.dart';

class PeltAndPellController extends GetxController {
  final PellAndPeltRepo pellAndPeltService = PellAndPeltService();

  // Loading
  RxBool peltAndPellLoading = false.obs;

  /// all avalilvable
  RxList<PeltAndPellDetails> peltAndPellDetailsList =
      <PeltAndPellDetails>[].obs;
  Rx<PeltAndPellDetails> toDaysPellAndPelt = PeltAndPellDetails().obs;

  ///this variable created for geting the reason text from the pell and pelt request page.
  TextEditingController reasonController = TextEditingController();

  ///this variable created for geting the FromDate from the pell and pelt request page.
  final TextEditingController fromDateController = TextEditingController();

  ///this varibale created for geting the ToDate from the pell and pelt request page.
  final TextEditingController toDateController = TextEditingController();

  ///this variable created for geting the login time of pell and pelt request page.
  RxString loginTimeReq = ''.obs;

  ///this variable created for geting the logout time of pell and pelt request page.
  RxString logoutTimeReq = ''.obs;

  ///this variable created for geting the pelt option from the pell and pelt request page.
  RxString peltOptionReq = ''.obs;

  ///this boolean value for the validation of pelt and pell request datas.
  RxBool errorCheckReq = false.obs;

  ///this formKey used for validating the formKeypeltAndPellReq
  GlobalKey<FormState> fomrKeypeltAndPellReq = GlobalKey<FormState>();

  RxBool pellAndPeltPendingLoading = false.obs;
  RxList<PendingPellAndPeltReq> pellAndPeltPendingList =
      <PendingPellAndPeltReq>[].obs;
  @override
  void onInit() {
    fetchPeltAndPellDetails();
    fetchPendingPellAndPelReq('pending');
    super.onInit();
  }

  Future<void> fetchPeltAndPellDetails() async {
    peltAndPellLoading.value = true;

    final result = await pellAndPeltService.getOwnPeltAndPellDetails();

    result.fold(
      (failure) {
        peltAndPellLoading.value = false;
      },
      (success) {
        peltAndPellDetailsList.value = success.data ?? [];

        /// find to days pell and pelt for
        for (var element in peltAndPellDetailsList) {
          if (element.availablePellAndPelt?.topPriority == true) {
            toDaysPellAndPelt.value = element;
            break;
          }
          if (element.requestedDetails == true &&
              DateTimeFormater.isTodayInRange(
                  element.availablePellAndPelt?.fromDate ?? '',
                  element.availablePellAndPelt?.toDate ?? '')) {
            toDaysPellAndPelt.value = element;
            break;
          }
          if (element.temporayDetails == true &&
              DateTimeFormater.isTodayInRange(
                  element.availablePellAndPelt?.fromDate ?? '',
                  element.availablePellAndPelt?.toDate ?? '')) {
            toDaysPellAndPelt.value = element;
            break;
          }
          if (element.defaultDetails == true) {
            toDaysPellAndPelt.value = element;
          }
        }
        Get.find<AttendenceController>().changeWorkModeSelection(
            toDaysPellAndPelt.value.availablePellAndPelt?.workMode ?? '',
            modes: toDaysPellAndPelt.value.availableWorkModes);
        peltAndPellDetailsList
            .removeWhere((e) => e.id == toDaysPellAndPelt.value.id);
        peltAndPellDetailsList.insert(0, toDaysPellAndPelt.value);
        peltAndPellLoading.value = false;
      },
    );
  }

  Future<String?> getCityFromLatLng(List<double>? cordinates) async {
    if (cordinates == null || cordinates.length != 2) return null;
    final locationService = LocationService();
    return await locationService.getCityFromLatLng(
        cordinates[0], cordinates[1]);
  }

  RxBool pellAndPeltReqLoading = false.obs;

  Future<void> peltAndPellRequest(BuildContext context) async {
    loginTimeReq.isEmpty
        ? errorCheckReq.value = true
        : errorCheckReq.value = false;
    logoutTimeReq.isEmpty
        ? errorCheckReq.value = true
        : errorCheckReq.value = false;
    peltOptionReq.isEmpty
        ? errorCheckReq.value = true
        : errorCheckReq.value = false;
    fromDateController.text.isEmpty
        ? errorCheckReq.value = true
        : errorCheckReq.value = false;
    toDateController.text.isEmpty
        ? errorCheckReq.value = true
        : errorCheckReq.value = false;
    reasonController.text.isEmpty
        ? errorCheckReq.value = true
        : errorCheckReq.value = false;
    if (fomrKeypeltAndPellReq.currentState!.validate()) {
      if (errorCheckReq.value) {
        return;
      }
      pellAndPeltReqLoading.value = true;
      final logintime =
          loginTimeReq.value.split(':').map((e) => int.parse(e)).toList();
      final logouttime =
          logoutTimeReq.value.split(':').map((e) => int.parse(e)).toList();
      final result = await pellAndPeltService.peltAndPellRequest(
          pellAndPeltRequest: PellAndPeltRequest(
        reason: reasonController.text,
        workMode: peltOptionReq.value,
        loginTime: DateTimeFormater.convertLocalToHHMMutc(DateTime.now()
            .copyWith(hour: logintime.first, minute: logintime.last)),
        logoutTime: DateTimeFormater.convertLocalToHHMMutc(DateTime.now()
            .copyWith(hour: logouttime.first, minute: logouttime.last)),
        fromDate: fromDateController.text,
        toDate: toDateController.text,
      ));
      result.fold((failure) {
        showCustomToast(
            message: 'Request submission failed. Please try again.');
      }, (success) {
        showCustomToast(message: 'Request submitted successfully!');
        pellAndPeltReqLoading.value = false;
        fetchPendingPellAndPelReq('pending');
        GoRouter.of(context).pop(context);
      });
      pellAndPeltReqLoading.value = false;
    }
  }

  Future<void> fetchPendingPellAndPelReq(String pendingOrReject) async {
    pellAndPeltPendingLoading.value = true;
    final result = await pellAndPeltService.pellAndPeltPendingReq(
        pendingOrReject: pendingOrReject);
    result.fold((failed) {
      // showCustomToast(message: 'failed to fetch pending pell and pelt request');
      pellAndPeltPendingLoading.value = false;
    }, (success) {
      pellAndPeltPendingList.value = success;
      pellAndPeltPendingLoading.value = false;
    });
    pellAndPeltPendingLoading.value = false;
  }
}
