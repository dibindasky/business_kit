import 'dart:convert';
import 'dart:io';

import 'package:bizkit/core/model/pagination_query/pagination_query.dart';
import 'package:bizkit/module/attendence/application/presentation/screens/attendence_selection/user/leaves/widgets/leave_success_dialog.dart';
import 'package:bizkit/module/attendence/data/service/leave/leave_service.dart';
import 'package:bizkit/module/attendence/domain/model/leaves/leave_balance_model/leave_balance_model.dart';
import 'package:bizkit/module/attendence/domain/model/leaves/leave_cancel_model/leave_cancel_model.dart';
import 'package:bizkit/module/attendence/domain/model/leaves/leave_request_model/leave_request_model.dart';
import 'package:bizkit/module/attendence/domain/model/leaves/leaves_filter_model/leaves_filter_model.dart';
import 'package:bizkit/module/attendence/domain/model/leaves/leaves_responce/request.dart';
import 'package:bizkit/packages/file_picker/file_picker_helper.dart';
import 'package:bizkit/utils/constants/colors.dart';
import 'package:bizkit/utils/constants/constant.dart';
import 'package:bizkit/utils/snackbar/flutter_toast.dart';
import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart' as mat;
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:go_router/go_router.dart';
import 'package:syncfusion_flutter_datepicker/datepicker.dart';

import '../../../domain/repository/service/leave_repo.dart';

class LeaveController extends GetxController {
  final LeaveRepo leaveService = LeaveService();

  final ScrollController leavesScrollController = ScrollController();

  @override
  void onInit() {
    getLeaveStatus();
    // leavesScrollController.addListener(leaveRequestsScrollListener);
    super.onInit();
  }

  // Loading indicators
  RxBool isSubmittingLeaveRequest = false.obs;
  RxBool isCancellingLeave = false.obs;
  RxBool isFetchingLeaveRequests = false.obs;
  RxBool isLeaveRequestsLoadMore = false.obs;
  RxBool isFetchingLeaveStatus = false.obs;

// Pagination controls
  int upcomingLeavePage = 1, pageSize = 10;
  int pastLeavePage = 1;

  final RxBool upcomingOrPast = false.obs;
  final RxBool managementSide = false.obs;

  /// Toggle for enabling/disabling date range selection
  RxBool isDateRangeEnabled = false.obs;

  RxBool leaveDateError = false.obs;
  final RxBool leaveTypeError = false.obs;

  Rx<PickerDateRange?> selectedRange = Rx<PickerDateRange?>(null);

  /// From and To dates for leave requests
  RxString fromDate = "".obs;
  RxString toDate = "".obs;

  // Leave Request Id
  RxString leaveRequestId = ''.obs;

  RxList<Request> leaveRequests = <Request>[].obs;

  var leaveStatus = <String, LeaveBalanceModel>{}.obs;

  RxList leaveTypes = [].obs;

  final mat.TextEditingController leaveReasonController =
      mat.TextEditingController();

  final GlobalKey<FormState> leaveRequestFormKey = GlobalKey<FormState>();

  /// Selected files for leave request attachments
  RxList<PlatformFile> selectedFiles = <PlatformFile>[].obs;

  void leaveRequestsScrollListener() {
    if (leavesScrollController.position.pixels ==
        leavesScrollController.position.maxScrollExtent) {
      getLeaveRequestsLoadMore();
    }
  }

  /// **Pick image files under 1MB for attachment**
  void pickFiles() async {
    final result = await FilePickerHelper.pickFilesUnder1MB(FileType.image);
    if (result != null) {
      selectedFiles.addAll(result);
    }
  }

  void changeFromDate(String date) {
    fromDate.value = date;
  }

  void changeToDate(String date) {
    toDate.value = date;
  }

  Future<void> submitLeaveRequest(
      {required LeaveRequestModel leaveRequestModel,
      required BuildContext context}) async {
    isSubmittingLeaveRequest.value = true;

    // Convert selected files to Base64 encoding
    leaveRequestModel.attachements = selectedFiles
        .map((file) => base64Encode(File(file.path ?? '').readAsBytesSync()))
        .toList();

    if (isDateRangeEnabled.value) {
      leaveRequestModel.fromDate = fromDate.value;
      leaveRequestModel.toDate = toDate.value;
    } else {
      leaveRequestModel.customDates ??= [];
      leaveRequestModel.customDates!.add(fromDate.value);
    }

    final result =
        await leaveService.leaveRequest(leaveRequestModel: leaveRequestModel);

    result.fold(
      (failure) {
        isSubmittingLeaveRequest.value = false;
        showCustomToast(message: errorMessage, backgroundColor: kred);
      },
      (success) {
        isSubmittingLeaveRequest.value = false;
        leaveRequestId.value = success.requestId ?? '';
        GoRouter.of(context).pop();
        showLeaveSuccessDialog(context: context);
      },
    );
  }

  Future<void> cancelLeaveRequest(
      {required LeaveCancelModel leaveCancelModel}) async {
    isCancellingLeave.value = true;

    final result =
        await leaveService.leaveCancel(leaveCancelModel: leaveCancelModel);

    result.fold(
      (failure) {
        isCancellingLeave.value = false;
        showCustomToast(message: errorMessage, backgroundColor: kred);
      },
      (success) {
        isCancellingLeave.value = false;
        showCustomToast(message: success.message ?? '');
      },
    );
  }

  Future<void> getLeaveRequests({
    LeavesFilterModel? leavesFilter,
  }) async {
    isFetchingLeaveRequests.value = true;
    upcomingOrPast.value ? upcomingLeavePage = 1 : pastLeavePage = 1;
    leaveRequests.value = [];
    final result = await leaveService.getLeaveRequests(
        leavesFilter: LeavesFilterModel(),
        paginationQuery: PaginationQuery(
            page: upcomingOrPast.value ? ++upcomingLeavePage : ++pastLeavePage,
            pageSize: pageSize));

    result.fold(
      (failure) {
        isFetchingLeaveRequests.value = false;
      },
      (success) {
        isFetchingLeaveRequests.value = false;
        leaveRequests.assignAll(success.requests ?? <Request>[]);
      },
    );
  }

  Future<void> getLeaveRequestsLoadMore(
      {LeavesFilterModel? leavesFilter}) async {
    if (isLeaveRequestsLoadMore.value = true) {
      return;
    }
    isLeaveRequestsLoadMore.value = true;

    final result = await leaveService.getLeaveRequests(
        leavesFilter: leavesFilter ?? LeavesFilterModel(),
        paginationQuery: PaginationQuery(
            page: upcomingOrPast.value ? ++upcomingLeavePage : ++pastLeavePage,
            pageSize: pageSize));

    result.fold(
      (failure) {
        isLeaveRequestsLoadMore.value = false;
      },
      (success) {
        leaveRequests.addAll(success.requests ?? <Request>[]);
        isLeaveRequestsLoadMore.value = false;
      },
    );
  }

  Future<void> getLeaveStatus() async {
    isFetchingLeaveStatus.value = true;
    final result = await leaveService.getLeaveStatus();

    result.fold(
      (failure) {
        isFetchingLeaveStatus.value = false;
      },
      (success) {
        if (success.data != null) {
          final leaveStatsData = success.data as Map<String, dynamic>;

          // Extract leave categories
          leaveTypes.value = leaveStatsData.keys.toList();

          for (var element in leaveTypes) {
            leaveStatus[element] =
                LeaveBalanceModel.fromJson(leaveStatsData[element]);
          }
        }
        isFetchingLeaveStatus.value = false;
      },
    );
  }
}
