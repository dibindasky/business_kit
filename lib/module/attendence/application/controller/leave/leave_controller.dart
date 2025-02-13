import 'dart:convert';
import 'dart:developer';
import 'dart:io';

import 'package:bizkit/core/model/pagination_query/pagination_query.dart';
import 'package:bizkit/module/attendence/application/presentation/screens/attendence_selection/user/leaves/widgets/leave_success_dialog.dart';
import 'package:bizkit/module/attendence/data/service/leave/leave_service.dart';
import 'package:bizkit/module/attendence/domain/model/leaves/leave_approve_or_reject/leave_approve_or_reject.dart';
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
  RxBool isFetchingPastLeaves = false.obs;
  RxBool isFetchingUpcomingLeaves = false.obs;
  RxBool isApprove = false.obs;
  RxBool isReject = false.obs;
  RxBool isLeaveRequestsLoadMore = false.obs;
  RxBool isFetchingLeaveStatus = false.obs;

// Pagination controls
  int upcomingLeavePage = 1, pageSize = 10;
  int pastLeavePage = 1;

  final RxBool upcomingOrPast = true.obs;
  final RxBool managementSide = false.obs;

  /// Toggle for enabling/disabling date range selection
  RxBool isDateRangeEnabled = false.obs;

  RxBool leaveDateError = false.obs;
  final RxBool leaveTypeError = false.obs;

  Rx<PickerDateRange?> selectedRange = Rx<PickerDateRange?>(null);

  /// From and To dates for leave requests
  RxString fromDate = "".obs;
  RxString toDate = "".obs;

  /// From and To dates for leave requests
  RxString filterFromDate = "".obs;
  RxString filterToDate = "".obs;

  // Leave Request Id
  RxString leaveRequestId = ''.obs;
  RxList<dynamic> leaveApproveLoading = [].obs;
  RxList<dynamic> leaveDeclineLoading = [].obs;

  RxList<Request> upcomingLeves = <Request>[].obs;
  RxList<Request> pastLeaves = <Request>[].obs;

  RxList<Request> upcomingLeveRequests = <Request>[].obs;
  RxList<Request> pastLeaveRequests = <Request>[].obs;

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

  Future<void> leaveApproveOrDecline(
      {required LeaveApproveOrReject leaveApproveOrReject}) async {
    if (leaveApproveOrReject.status == 'approved') {
      leaveApproveLoading.add(leaveApproveOrReject.requestId ?? '');
    } else {
      leaveDeclineLoading.add(leaveApproveOrReject.requestId ?? '');
    }

    final result = await leaveService.leaveApproveOrReject(
        leaveApproveOrReject: leaveApproveOrReject);

    result.fold(
      (failure) {
        if (leaveApproveOrReject.status == 'approved') {
          leaveApproveLoading.remove(leaveApproveOrReject.requestId ?? '');
        } else {
          leaveDeclineLoading.remove(leaveApproveOrReject.requestId ?? '');
        }
        showCustomToast(message: errorMessage, backgroundColor: kred);
      },
      (success) {
        if (leaveApproveOrReject.status == 'approved') {
          leaveApproveLoading.remove(leaveApproveOrReject.requestId ?? '');
        } else {
          leaveDeclineLoading.remove(leaveApproveOrReject.requestId ?? '');
        }
        showCustomToast(message: success.message ?? '');
      },
    );
  }

  /// **Fetch leave requests with dynamic date range**
  Future<void> getUpcomingLeaveRequests({
    required LeavesFilterModel leavesFilter,
  }) async {
    isFetchingUpcomingLeaves.value = true;
    upcomingLeavePage = 1;
    upcomingLeves.value = [];
    pastLeaves.value = [];

    // **Determine Date Range**
    DateTime today = DateTime.now();
    String formattedToday =
        "${today.year}-${today.month.toString().padLeft(2, '0')}-${today.day.toString().padLeft(2, '0')}";

    if (upcomingOrPast.value) {
      // Upcoming: from today to year-end
      filterFromDate.value = formattedToday;
      filterToDate.value = "${today.year}-12-31";
    }

    final result = await leaveService.getLeaveRequests(
      leavesFilter: leavesFilter,
      paginationQuery: PaginationQuery(
        page: upcomingLeavePage,
        pageSize: pageSize,
      ),
    );

    result.fold(
      (failure) {
        isFetchingUpcomingLeaves.value = false;
      },
      (success) {
        isFetchingUpcomingLeaves.value = false;
        if (!managementSide.value) {
          upcomingLeves.assignAll(success.requests ?? <Request>[]);
          log('upcomingLeves :${upcomingLeves.length} ');
        } else {
          upcomingLeveRequests.assignAll(success.requests ?? <Request>[]);
          log('upcomingLeveRequests :${upcomingLeves.length} ');
        }
      },
    );
  }

  Future<void> getPastLeaveRequests({
    required LeavesFilterModel leavesFilter,
  }) async {
    isFetchingPastLeaves.value = true;
    upcomingLeavePage = 1;
    upcomingLeves.value = [];
    pastLeaves.value = [];

    // **Determine Date Range**
    DateTime today = DateTime.now();

    if (!upcomingOrPast.value) {
      // Past: from Jan 1st to yesterday
      filterFromDate.value = "${today.year}-01-01";
      DateTime yesterday = today.subtract(const Duration(days: 1));
      filterToDate.value =
          "${yesterday.year}-${yesterday.month.toString().padLeft(2, '0')}-${yesterday.day.toString().padLeft(2, '0')}";
    }

    final result = await leaveService.getLeaveRequests(
      leavesFilter: leavesFilter,
      paginationQuery: PaginationQuery(
        page: upcomingLeavePage,
        pageSize: pageSize,
      ),
    );

    result.fold(
      (failure) {
        isFetchingPastLeaves.value = false;
      },
      (success) {
        isFetchingPastLeaves.value = false;
        if (!managementSide.value) {
          pastLeaves.assignAll(success.requests ?? <Request>[]);
          log('pastLeaves :${pastLeaves.length} ');
        } else {
          pastLeaveRequests.assignAll(success.requests ?? <Request>[]);
          log('pastLeaveRequests :${pastLeaveRequests.length} ');
        }
      },
    );
  }

  Future<void> getLeaveRequestsLoadMore(
      {LeavesFilterModel? leavesFilter}) async {
    // if (isLeaveRequestsLoadMore.value = true) {
    //   return;
    // }
    // isLeaveRequestsLoadMore.value = true;

    // final result = await leaveService.getLeaveRequests(
    //     leavesFilter: leavesFilter ?? LeavesFilterModel(),
    //     paginationQuery: PaginationQuery(
    //         page: upcomingOrPast.value ? ++upcomingLeavePage : ++pastLeavePage,
    //         pageSize: pageSize));

    // result.fold(
    //   (failure) {
    //     isLeaveRequestsLoadMore.value = false;
    //   },
    //   (success) {
    //     upcomingLeves.addAll(success.requests ?? <Request>[]);
    //     isLeaveRequestsLoadMore.value = false;
    //   },
    // );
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
