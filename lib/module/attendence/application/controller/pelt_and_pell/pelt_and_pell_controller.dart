import 'dart:developer';

import 'package:bizkit/module/attendence/application/controller/attendence/attendence_controller.dart';
import 'package:bizkit/module/attendence/data/service/attendance/attendence_service.dart';
import 'package:bizkit/module/attendence/data/service/pell_and_pelt/pell_and_pelt_service.dart';
import 'package:bizkit/module/attendence/domain/model/attendence/attendence_model/attendence_model.dart';
import 'package:bizkit/module/attendence/domain/model/attendence/attendence_responce/attendence_responce.dart';
import 'package:bizkit/module/attendence/domain/model/pelt_and_pell/assign_pell_and_pelt/assign_pell_and_pelt.dart';
import 'package:bizkit/module/attendence/domain/model/pelt_and_pell/available_ms_pell_and_pelt/available_ms_pell_and_pelt.dart';
import 'package:bizkit/module/attendence/domain/model/pelt_and_pell/get_pell_and_pelt_query/get_pell_and_pelt_query.dart';
import 'package:bizkit/module/attendence/domain/model/pelt_and_pell/own_pelt_and_pell_details/pell_and_pelt_details.dart';
import 'package:bizkit/module/attendence/domain/model/pelt_and_pell/pell_and_pelt_accept_or_reject/pell_and_pelt_accept_or_reject/pell_and_pelt_accept_or_reject.dart';
import 'package:bizkit/module/attendence/domain/model/pelt_and_pell/pell_and_pelt_request/pell_and_pelt_request.dart';
import 'package:bizkit/module/attendence/domain/model/pelt_and_pell/pending_pell_and_pelt_req/pending_pell_and_pelt_req.dart';
import 'package:bizkit/module/attendence/domain/repository/service/pell_and_pelt_repo.dart';
import 'package:bizkit/packages/location/location_service.dart';
import 'package:bizkit/utils/intl/intl_date_formater.dart';
import 'package:bizkit/utils/snackbar/flutter_toast.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:go_router/go_router.dart';

import '../../../domain/repository/service/attendence_repo.dart';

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

  ///variable created for loading for the management available pell and pelt.
  RxBool availableMsPellAndPeltLoading = false.obs;

  ///this variable for available pell and pelt of management.
  Rx<AvailableMsPellAndPelt> availableMsPellAndPelt =
      AvailableMsPellAndPelt().obs;

  ///user side own pending pell and pelt list
  RxBool pellAndPeltPendingLoading = false.obs;
  RxList<PendingPellAndPeltReq> pellAndPeltPendingList =
      <PendingPellAndPeltReq>[].obs;

  // ///user side own availble pell and pelt list
  // RxBool pellAndPeltAvailableLoading = false.obs;
  // RxList<PendingPellAndPeltReq> pellAndPeltAvailbleList =
  //     <PendingPellAndPeltReq>[].obs;

  @override
  void onInit() {
    fetchPeltAndPellDetails();
    fetchPendingPellAndPelReq('pending');
    scrollController.addListener(scrollListener);
    super.onInit();
  }

  ScrollController scrollController = ScrollController();
  RxBool employeeListPaginationLoading = false.obs;
  int pageSize = 15;
  int pageNumber = 1;

  void scrollListener() {
    if (scrollController.position.pixels ==
        scrollController.position.maxScrollExtent) {
      getAttendanceemployeeList(pagination: true);
    }
  }

  ///this function for user side geting user details of pell and pelt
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
    peltAndPellLoading.value=false;
  }

  Future<String?> getCityFromLatLng(List<double>? cordinates) async {
    if (cordinates == null || cordinates.length != 2) return null;
    final locationService = LocationService();
    return await locationService.getCityFromLatLng(
        cordinates[0], cordinates[1]);
  }

  RxBool pellAndPeltReqLoading = false.obs;

  ///function created for user side pell and pelt create and request to the management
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

  ///user side pending pell and pelt
  Future<void> fetchPendingPellAndPelReq(String pendingOrReject) async {
    pellAndPeltPendingLoading.value = true;
    final result = await pellAndPeltService.pellAndPeltPendingReq(
        pendingOrReject: GetPellAndPeltQuery(statusType: pendingOrReject));
    result.fold((failed) {
      // showCustomToast(message: 'failed to fetch pending pell and pelt request');
      pellAndPeltPendingLoading.value = false;
    }, (success) {
      pellAndPeltPendingList.value = success;
      pellAndPeltPendingLoading.value = false;
    });
    pellAndPeltPendingLoading.value = false;
  }

  ///user side available pell and pelt
  // Future<void> fetchAvailblePellAndPelReq(String pendingOrReject) async {
  //   pellAndPeltAvailableLoading.value = true;
  //   final result = await pellAndPeltService.pellAndPeltPendingReq(
  //       pendingOrReject: GetPellAndPeltQuery(statusType: pendingOrReject));
  //   result.fold((failed) {
  //     // showCustomToast(message: 'failed to fetch pending pell and pelt request');
  //     pellAndPeltAvailableLoading.value = false;
  //   }, (success) {
  //     pellAndPeltAvailbleList.value = success;
  //     pellAndPeltAvailableLoading.value = false;
  //   });
  //   pellAndPeltAvailableLoading.value = false;
  // }

  ///management side an employee's pending pell and pelt list
  RxList<PendingPellAndPeltReq> msPellAndPeltPendingList =
      <PendingPellAndPeltReq>[].obs;

  ///management side an employee's pending pell and pelt loading
  RxBool msPellAndPeltPendingLoading = false.obs;

  ///management side an employee's pending pell and pelt error check (if the function call is failure)
  RxBool msPellAndPeltPendingErrorCheck = false.obs;

  ///management side an employee's pending pell and pelt list requests
  Future<void> fetchMsPendingPellAndPeltReq(String pendingOrReject,
      {String? employeeId}) async {
    msPellAndPeltPendingLoading.value = true;
    final result = await pellAndPeltService.pellAndPeltPendingReq(
        pendingOrReject: GetPellAndPeltQuery(
            statusType: pendingOrReject,
            employeeId:
                employeeId ?? msUserDetailfromEmployeeList.value.employeeId));
    result.fold((failed) {
      msPellAndPeltPendingErrorCheck.value = true;
      showCustomToast(
          message: 'failed to fetch ms user pending pell and pelt request');
      msPellAndPeltPendingLoading.value = false;
    }, (success) {
      msPellAndPeltPendingErrorCheck.value = false;
      msPellAndPeltPendingList.value = success;
      msPellAndPeltPendingLoading.value = false;
    });
    msPellAndPeltPendingLoading.value = false;
  }
  ///management side an employee's available pell and pelt list
  RxList<PendingPellAndPeltReq> msPellAndPeltavailbleList =
      <PendingPellAndPeltReq>[].obs;
  ///management side an employee's availble pell and pelt loading
  RxBool msPellAndPeltavailableLoading = false.obs;
  ///management side an employee's available pell and pelt error check(if got  any error in the api call or got failure in the api call)
  RxBool msPellAndPeltavailableErrorCheck = false.obs;

  ///management side an employee's available pell and pelt
  Future<void> fetchMsAvailblePellAndPeltReq(String pendingOrReject,
      {String? employeeId}) async {
    msPellAndPeltavailableLoading.value = true;
    final result = await pellAndPeltService.pellAndPeltPendingReq(
        pendingOrReject: GetPellAndPeltQuery(
            statusType: pendingOrReject,
            employeeId:
                employeeId ?? msUserDetailfromEmployeeList.value.employeeId));
    result.fold((failed) {
      msPellAndPeltavailableErrorCheck.value = true;
      showCustomToast(
          message: 'failed to fetch ms user pending pell and pelt request');
      msPellAndPeltavailableLoading.value = false;
    }, (success) {
      msPellAndPeltavailableErrorCheck.value = false;
      msPellAndPeltavailbleList.value = success;
      msPellAndPeltavailableLoading.value = false;
    });
    msPellAndPeltavailableLoading.value = false;
  }

  RxBool errorCheck = false.obs;
  Future<void> getAvailableMsPellAndPelt() async {
    availableMsPellAndPeltLoading.value = true;
    final result = await pellAndPeltService.availableMsPellAndPelt();
    result.fold((failure) {
      showCustomToast(message: 'failed to fetch avilable pell and pelt');
      availableMsPellAndPeltLoading.value = false;
      errorCheck.value = true;
    }, (success) {
      errorCheck.value = false;
      availableMsPellAndPeltLoading.value = false;
      availableMsPellAndPelt.value = success;
      log(availableMsPellAndPelt.toJson());
    });
    availableMsPellAndPeltLoading.value = false;
  }

  final attendanceController = Get.find<AttendenceController>();
  final AttendenceRepo attendenceService = AttendenceService();
  RxBool employeeListLoading = false.obs;
  RxBool employeeListErrorCheck = false.obs;
  RxList<AttendenceResponce> attendanceEmployeeList =
      <AttendenceResponce>[].obs;

  Rx<AttendenceResponce> msUserDetailfromEmployeeList =
      AttendenceResponce().obs;

  Future<void> getAttendanceemployeeList({bool pagination = false}) async {
    if(pagination&&employeeListPaginationLoading.value){
      return; 
    } 
    if (pagination) {
      
      pageNumber += 1;
      employeeListPaginationLoading.value = true;
    } else {
      pageNumber = 1;
      pageSize = 15;
      employeeListLoading.value = true;
    }
    final date = DateTimeFormater.dateTimeFormat(
      DateTime.now(), 
    );

    final result = await attendenceService.getAttendenceList(
        attendenceModel: AttendenceModel(
            fromDate: date,
            toDate: date,
            page: pageNumber,
            pageSize: pageSize));
    result.fold(
      (failure) {
        employeeListErrorCheck.value = true;
        employeeListLoading.value = false;
        employeeListPaginationLoading.value = false;
      },
      (success) {
        if (pagination) {
          employeeListErrorCheck.value = false;
          attendanceEmployeeList.addAll(success);
        } else {
          employeeListErrorCheck.value = false;
          attendanceEmployeeList.assignAll(success);
        }
        employeeListLoading.value = false;
        employeeListPaginationLoading.value = false;
      },
    );
  }

  RxList<String>assignPellAndPeltListLoading=[''].obs;
  Future<void> assignpPellAndPelt(
      {required String branchId, required String pellAndPeltId}) async {
        assignPellAndPeltListLoading.add(pellAndPeltId);
    final result = await pellAndPeltService.assignMsPellAndPelt(
        assignPellAndPelt: AssignPellAndPelt(
            branchId: branchId,
            employeeIds: [msUserDetailfromEmployeeList.value.employeeId ?? ''],
            pellPeltId: pellAndPeltId));
    result.fold((failure) {
      showCustomToast(message: 'failed to assign the pell and pelt');
    }, (success) {
      showCustomToast(message: 'successfully assign the pell and pelt');
    });
    assignPellAndPeltListLoading.remove(pellAndPeltId);
  }

  RxList<String>acceptOrRejectListLoading=[''].obs;

  pendingReqAcceptOrReject(
      {PellAndPeltAcceptOrReject? pellAndPeltAcceptOrReject}) async {
        acceptOrRejectListLoading.add(pellAndPeltAcceptOrReject?.requestId??'');
    final result = await pellAndPeltService.msAcceptOrReject(
        pellAndPeltAcceptOrReject: pellAndPeltAcceptOrReject!);
    result.fold((failure) {
      showCustomToast(message: 'failed to accept or reject the pell and pelt');
    }, (success) {
      var pellIndex = msPellAndPeltPendingList.indexWhere(
          (value) => value.id == pellAndPeltAcceptOrReject.requestId);
      if (pellAndPeltAcceptOrReject.status == 'accepted') {
        msPellAndPeltavailbleList.insert(
            0, msPellAndPeltPendingList[pellIndex]);
      }
      msPellAndPeltPendingList.removeAt(pellIndex);
      showCustomToast(
          message: 'successfully done accept or reject the pell and pelt');
    });
     acceptOrRejectListLoading.add(pellAndPeltAcceptOrReject.requestId??'');
  }
}
