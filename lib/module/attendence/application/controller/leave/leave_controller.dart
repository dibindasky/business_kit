import 'dart:convert';
import 'dart:io';

import 'package:bizkit/core/model/pagination_query/pagination_query.dart';
import 'package:bizkit/module/attendence/application/presentation/screens/attendence_selection/user/leaves/widgets/leave_success_dialog.dart';
import 'package:bizkit/module/attendence/data/service/leave/leave_service.dart';
import 'package:bizkit/module/attendence/domain/model/attendence/create_report/document.dart';
import 'package:bizkit/module/attendence/domain/model/leaves/leave_approve_or_reject/leave_approve_or_reject.dart';
import 'package:bizkit/module/attendence/domain/model/leaves/leave_balance_model/leave_balance_model.dart';
import 'package:bizkit/module/attendence/domain/model/leaves/leave_cancel_model/leave_cancel_model.dart';
import 'package:bizkit/module/attendence/domain/model/leaves/leave_request_model/leave_request_model.dart';
import 'package:bizkit/module/attendence/domain/model/leaves/leaves_filter_model/leaves_filter_model.dart';
import 'package:bizkit/module/attendence/domain/model/leaves/leaves_responce/request.dart';
import 'package:bizkit/module/attendence/domain/model/report/employee_side/department_report_model/department.dart';
import 'package:bizkit/module/attendence/domain/model/report/employee_side/department_report_model/department_report_model.dart';
import 'package:bizkit/module/module_manager/application/controller/auth_controller.dart';
import 'package:bizkit/packages/file_picker/file_picker_helper.dart';
import 'package:bizkit/utils/constants/colors.dart';
import 'package:bizkit/utils/constants/constant.dart';
import 'package:bizkit/utils/debouncer/debouncer.dart';
import 'package:bizkit/utils/intl/intl_date_formater.dart';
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

  final ScrollController upcomingLeavesScrollController = ScrollController();
  final ScrollController pastLeavesScrollController = ScrollController();

  @override
  void onInit() {
    // getLeaveStatus();
    upcomingLeavesScrollController.addListener(upcomingLeavesScrollListener);
    pastLeavesScrollController.addListener(pastLeavesScrollListener);
    super.onInit();
  }

  // Loading indicators
  RxBool isSubmittingLeaveRequest = false.obs;
  RxBool isCancellingLeave = false.obs;
  RxBool isFetchingPastLeaves = false.obs;
  RxBool isFetchingUpcomingLeaves = false.obs;
  RxBool isFetchingPastLeavesError = false.obs;
  RxBool isFetchingUpcomingLeavesError = false.obs;
  RxBool isApprove = false.obs;
  RxBool isReject = false.obs;
  RxBool isUpcomingLeavesLoadMore = false.obs;
  RxBool isPastLeavesLoadMore = false.obs;
  RxBool isFetchingLeaveStatus = false.obs;
  RxBool isFetchingLeaveStatusError = false.obs;
  RxBool isFetchingLeaveRequests = false.obs;

  RxBool showDropdown = false.obs;

  /// will show the dates that alredy applied for leaves which alredy approved
  RxList<String> alredyAppliedDatesError = <String>[].obs;

// Pagination controls
  int upcomingLeavePage = 1, pageSize = 5;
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
  RxString fromDateCalendar = "".obs;
  RxString toDateCalendar = "".obs;

  /// From and To dates for leave requests
  RxString filterFromDate = "".obs;
  RxString filterToDate = "".obs;

  RxString filterType = "all".obs;
  final RxBool viewAll = true.obs;

  LeavesFilterModel leavesFilterModel = LeavesFilterModel();

  // Leave Request Id
  RxString leaveRequestId = ''.obs;

  final RxInt _selectedTabIndex = 0.obs;
  int get selectedTabIndex => _selectedTabIndex.value;

  Rx<Department> selectedDepartment = Department().obs;
  Rx<DepartmentReportModel> departmentReport = DepartmentReportModel().obs;

  RxList<dynamic> leaveApproveLoading = [].obs;
  RxList<dynamic> leaveDeclineLoading = [].obs;

  // store all leaves in date range
  RxList<Request> leavesrequests = <Request>[].obs;

  RxList<Request> upcomingLeves = <Request>[].obs;
  RxList<Request> pastLeaves = <Request>[].obs;

  RxList<Request> upcomingLeveRequests = <Request>[].obs;
  RxList<Request> pastLeaveRequests = <Request>[].obs;

  /// selected leave request for leave detail view and spot udation of leave
  /// accouring to the cancel and acception and rejection
  Rx<Request> selectedLeaveRequest = Request().obs;

  var leaveStatus = <String, LeaveBalanceModel>{}.obs;

  RxList leaveTypes = [].obs;

  RxList<DateTime> selectedDates = <DateTime>[].obs; // Store multiple dates
  RxList<DateTime> selectedDatesCalendar =
      <DateTime>[].obs; // Store multiple dates

  final mat.TextEditingController leaveReasonController =
      mat.TextEditingController();

  final mat.TextEditingController leaveReqSearchController =
      mat.TextEditingController();

  final mat.TextEditingController reasonController =
      mat.TextEditingController();

  final GlobalKey<FormState> leaveRequestFormKey = GlobalKey<FormState>();

  /// Selected files for leave request attachments
  RxList<PlatformFile> selectedFiles = <PlatformFile>[].obs;

  final Debouncer debouncer = Debouncer(milliseconds: 300);

  /// from and to Dates for calender leaves
  DateTime fromDateView =
          DateTime(DateTime.now().year, DateTime.now().month, 1),
      endDateView = DateTime(
          DateTime.now().month == 12
              ? DateTime.now().year + 1
              : DateTime.now().year,
          DateTime.now().month == 12 ? 1 : DateTime.now().month + 1,
          1);

  void setLeaveRangesForCalender(
      {DateTime? fromDateView,
      DateTime? endDateView,
      bool setDateOnly = false}) {
    if (fromDateView == null || endDateView == null) {
      this.fromDateView =
          DateTime(DateTime.now().year, DateTime.now().month, 1);
      this.endDateView = DateTime(
          DateTime.now().month == 12
              ? DateTime.now().year + 1
              : DateTime.now().year,
          DateTime.now().month == 12 ? 1 : DateTime.now().month + 1,
          1);
    } else {
      this.fromDateView = fromDateView;
      this.endDateView = endDateView;
    }
    if (setDateOnly) return;
    getAllLeaveInDateRange(
        fromDate: DateTimeFormater.dateTimeFormat(this.fromDateView),
        toDate: DateTimeFormater.dateTimeFormat(this.endDateView),
        showLoader: true,
        limit: 30);
  }

  /// Scroll listener for upcoming leaves pagination
  void upcomingLeavesScrollListener() {
    if (upcomingLeavesScrollController.position.pixels ==
        upcomingLeavesScrollController.position.maxScrollExtent) {
      fetchMoreUpcomingLeaveRequests();
    }
  }

  void updateSelectedDates(List<DateTime> dates) {
    selectedDates.value = dates;
  }

  void selectTab(int index) {
    _selectedTabIndex.value = index;
    switch (_selectedTabIndex.value) {
      case 0:
        filterType.value = 'all';
        break;
      case 1:
        filterType.value = 'pending';
        break;
      case 2:
        filterType.value = 'approved';
        break;
      case 3:
        filterType.value = 'rejected';
        break;
      default:
        filterType.value = 'all';
        break;
    }
    if (upcomingOrPast.value) {
      getUpcomingLeaveRequests();
    } else {
      getPastLeaveRequests();
    }
  }

  /// Scroll listener for past leaves pagination
  void pastLeavesScrollListener() {
    if (pastLeavesScrollController.position.pixels ==
        pastLeavesScrollController.position.maxScrollExtent) {
      fetchMorePastLeaveRequests();
    }
  }

  /// **Pick image files under 1MB for leave request attachment**
  void pickFiles() async {
    if (isSubmittingLeaveRequest.value) return;
    final result = await FilePickerHelper.pickFilesUnder1MB(
        allowedExtensions: ['pdf', 'png', 'jpg', 'jpeg']);
    if (result != null) {
      int j = 0;
      for (int i = (selectedFiles.length); i < 3; i++) {
        if (result.length > j) {
          selectedFiles.insert(0, result[j++]);
        }
      }
      if (selectedFiles.length + result.length > 3) {
        showCustomToast(message: 'max three files can be uploaded');
      }
    }
  }

  /// Updates the 'From Date' value for leave requests
  void changeFromDate(String date) {
    fromDateCalendar.value = date;
  }

  /// Updates the 'To Date' value for leave requests
  void changeToDate(String date) {
    toDateCalendar.value = date;
  }

  final reportDocuments = <Document>[].obs;

  /// Submits a new leave request
  Future<void> submitLeaveRequest(
      {required LeaveRequestModel leaveRequestModel,
      required BuildContext context}) async {
    isSubmittingLeaveRequest.value = true;
    alredyAppliedDatesError.value = [];

    // Convert selected files to Base64 encoding or pass an empty list if none
    reportDocuments.value = [];
    for (int i = 0; i < selectedFiles.length; i++) {
      reportDocuments.add(Document(
          document:
              base64Encode(File(selectedFiles[i].path ?? '').readAsBytesSync()),
          documentType: selectedFiles[i].extension == 'pdf'
              ? selectedFiles[i].extension
              : null));
    }
    leaveRequestModel.documents = reportDocuments;
    if (isDateRangeEnabled.value) {
      leaveRequestModel.fromDate = fromDate.value;
      leaveRequestModel.toDate = toDate.value;
    } else {
      leaveRequestModel.customDates = (selectedDates.isNotEmpty
          ? (selectedDates..sort())
              .map((date) => DateTimeFormater.dateTimeFormat(date))
              .toList()
          : []);
      // leaveRequestModel.customDates!.add(fromDate.value);
    }

    final result =
        await leaveService.leaveRequest(leaveRequestModel: leaveRequestModel);

    result.fold(
      (failure) {
        isSubmittingLeaveRequest.value = false;
        print('date error => ${failure.data}');
        showCustomToast(
            message: failure.message ?? errorMessage, backgroundColor: kred);
        alredyAppliedDatesError.value = (failure.data as List<dynamic>?)
                ?.map((e) => e.toString())
                .toList() ??
            [];
        print('date error => ${alredyAppliedDatesError.value}');
      },
      (success) {
        isSubmittingLeaveRequest.value = false;
        leaveRequestId.value = success.requestId ?? '';
        GoRouter.of(context).pop();
        showLeaveSuccessDialog(context: context);
        getUpcomingLeaveRequests();
      },
    );
  }

  /// Cancels an existing leave request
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

        /// for canceling custom dates add if condition and
        /// add proper logic in the else conditon to cancel rebuild detail poup
        // if (leaveCancelModel.cancelledDates?.isEmpty ?? false) {
        selectedLeaveRequest.value =
            selectedLeaveRequest.value.copyWith(status: 'cancelled');
        // } else {
        //   selectedLeaveRequest.value = selectedLeaveRequest.value.copyWith(
        //       status: selectedLeaveRequest.value.customDates?.length == 1
        //           ? 'cancelled'
        //           : selectedLeaveRequest.value.status,
        //       customDates: selectedLeaveRequest.value.customDates
        //           ?.where((element) =>
        //               !leaveCancelModel.cancelledDates!.contains(element))
        //           .toList());
        // }
        if (upcomingOrPast.value) {
          getUpcomingLeaveRequests();
        } else {
          getPastLeaveRequests();
        }
      },
    );
  }

  /// Approves or rejects a leave request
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
        final authContoller = Get.find<AuthenticationController>();
        if (leaveApproveOrReject.status == 'approved') {
          if (upcomingOrPast.value) {
            upcomingLeveRequests[upcomingLeveRequests.indexWhere((element) =>
                    element.id == leaveApproveOrReject.requestId)] =
                upcomingLeveRequests[upcomingLeveRequests.indexWhere(
                        (element) =>
                            element.id == leaveApproveOrReject.requestId)]
                    .copyWith(
              status: 'approved',
              approvedByUserName: authContoller.userName.value,
            );

            leaveApproveLoading.remove(leaveApproveOrReject.requestId ?? '');
          } else {
            pastLeaveRequests[pastLeaveRequests.indexWhere((element) =>
                    element.id == leaveApproveOrReject.requestId)] =
                pastLeaveRequests[pastLeaveRequests.indexWhere((element) =>
                        element.id == leaveApproveOrReject.requestId)]
                    .copyWith(
              status: 'approved',
              approvedByUserName: authContoller.userName.value,
            );

            leaveApproveLoading.remove(leaveApproveOrReject.requestId ?? '');
          }
        } else {
          if (upcomingOrPast.value) {
            upcomingLeveRequests[upcomingLeveRequests.indexWhere((element) =>
                    element.id == leaveApproveOrReject.requestId)] =
                upcomingLeveRequests[upcomingLeveRequests.indexWhere(
                        (element) =>
                            element.id == leaveApproveOrReject.requestId)]
                    .copyWith(
              status: 'rejected',
              rejectedByUserName: authContoller.userName.value,
            );

            leaveDeclineLoading.remove(leaveApproveOrReject.requestId ?? '');
          } else {
            pastLeaveRequests[pastLeaveRequests.indexWhere((element) =>
                    element.id == leaveApproveOrReject.requestId)] =
                pastLeaveRequests[pastLeaveRequests.indexWhere((element) =>
                        element.id == leaveApproveOrReject.requestId)]
                    .copyWith(
              status: 'rejected',
              rejectedByUserName: authContoller.userName.value,
            );

            leaveDeclineLoading.remove(leaveApproveOrReject.requestId ?? '');
          }
        }
        showCustomToast(message: success.message ?? '');
      },
    );
  }

  void upcomingDateRange() {
    DateTime today = DateTime.now();
    String formattedToday =
        "${today.year}-${today.month.toString().padLeft(2, '0')}-${today.day.toString().padLeft(2, '0')}";

    if (upcomingOrPast.value) {
      // Upcoming: from today to year-end
      filterFromDate.value = formattedToday;
      filterToDate.value = "${today.year}-12-31";
    }
  }

  Future<void> getUpcomingLeaveRequests() async {
    isFetchingUpcomingLeaves.value = true;
    isFetchingUpcomingLeavesError.value = false;
    upcomingLeavePage = 1;

    if (managementSide.value) {
      upcomingLeveRequests.value = [];
    } else {
      upcomingLeves.value = [];
    }

    // **Determine Date Range**
    upcomingDateRange();
    if (!managementSide.value) {
      leavesFilterModel = LeavesFilterModel(
        fromDate: filterFromDate.value,
        toDate: filterToDate.value,
      );
    } else {
      leavesFilterModel = LeavesFilterModel(
        fromDate: filterFromDate.value,
        toDate: filterToDate.value,
        viewAll: viewAll.value,
        filterBy: filterType.value,
        departmentId:
            showDropdown.value ? (selectedDepartment.value.id ?? '') : null,
        searchTerm: leaveReqSearchController.text,
      );
    }

    final result = await leaveService.getLeaveRequests(
      leavesFilter: leavesFilterModel,
      paginationQuery: PaginationQuery(
        page: upcomingLeavePage,
        pageSize: pageSize,
      ),
    );

    result.fold(
      (failure) {
        isFetchingUpcomingLeaves.value = false;
        isFetchingUpcomingLeavesError.value = true;
      },
      (success) {
        isFetchingUpcomingLeaves.value = false;
        if (!managementSide.value) {
          upcomingLeves.assignAll(success.requests ?? <Request>[]);
        } else {
          upcomingLeveRequests.assignAll(success.requests ?? <Request>[]);
        }
      },
    );
  }

  Future<void> fetchMoreUpcomingLeaveRequests() async {
    if (isUpcomingLeavesLoadMore.value == true) {
      return;
    }
    isUpcomingLeavesLoadMore.value = true;

    // **Determine Date Range**
    upcomingDateRange();

    final result = await leaveService.getLeaveRequests(
      leavesFilter: leavesFilterModel,
      paginationQuery: PaginationQuery(
        page: ++upcomingLeavePage,
        pageSize: pageSize,
      ),
    );

    result.fold(
      (failure) {
        isUpcomingLeavesLoadMore.value = false;
      },
      (success) {
        isUpcomingLeavesLoadMore.value = false;
        if (!managementSide.value) {
          upcomingLeves.addAll(success.requests ?? <Request>[]);
        } else {
          upcomingLeveRequests.addAll(success.requests ?? <Request>[]);
        }
      },
    );
  }

  void pastDateRange() {
    DateTime today = DateTime.now();

    if (!upcomingOrPast.value) {
      // Past: from Jan 1st to yesterday
      filterFromDate.value = "${today.year}-01-01";
      DateTime yesterday = today.subtract(const Duration(days: 1));
      filterToDate.value =
          "${yesterday.year}-${yesterday.month.toString().padLeft(2, '0')}-${yesterday.day.toString().padLeft(2, '0')}";
    }
  }

  Future<void> getPastLeaveRequests() async {
    isFetchingPastLeaves.value = true;
    isFetchingPastLeavesError.value = false;
    pastLeavePage = 1;
    if (!managementSide.value) {
      pastLeaves.value = [];
    } else {
      pastLeaveRequests.value = [];
    }
    // **Determine Date Range**
    pastDateRange();

    if (!managementSide.value) {
      leavesFilterModel = LeavesFilterModel(
        fromDate: filterFromDate.value,
        toDate: filterToDate.value,
      );
    } else {
      leavesFilterModel = LeavesFilterModel(
        fromDate: filterFromDate.value,
        toDate: filterToDate.value,
        viewAll: viewAll.value,
        filterBy: filterType.value,
        departmentId:
            showDropdown.value ? (selectedDepartment.value.id ?? '') : null,
        searchTerm: leaveReqSearchController.text,
      );
    }

    final result = await leaveService.getLeaveRequests(
      leavesFilter: leavesFilterModel,
      paginationQuery: PaginationQuery(
        page: pastLeavePage,
        pageSize: pageSize,
      ),
    );

    result.fold(
      (failure) {
        isFetchingPastLeaves.value = false;
        isFetchingPastLeavesError.value = true;
      },
      (success) {
        isFetchingPastLeaves.value = false;
        if (!managementSide.value) {
          pastLeaves.assignAll(success.requests ?? <Request>[]);
        } else {
          pastLeaveRequests.assignAll(success.requests ?? <Request>[]);
        }
      },
    );
  }

  Future<void> fetchMorePastLeaveRequests() async {
    if (isPastLeavesLoadMore.value == true) {
      return;
    }
    isPastLeavesLoadMore.value = true;

    // **Determine Date Range**
    pastDateRange();

    final result = await leaveService.getLeaveRequests(
      leavesFilter: leavesFilterModel,
      paginationQuery: PaginationQuery(
        page: ++pastLeavePage,
        pageSize: pageSize,
      ),
    );

    result.fold(
      (failure) {
        isPastLeavesLoadMore.value = false;
      },
      (success) {
        isPastLeavesLoadMore.value = false;
        if (!managementSide.value) {
          pastLeaves.addAll(success.requests ?? <Request>[]);
        } else {
          pastLeaveRequests.addAll(success.requests ?? <Request>[]);
        }
      },
    );
  }

  /// Fetches the leave balance/status
  Future<void> getLeaveStatus() async {
    if (leaveTypes.isEmpty) {
      isFetchingLeaveStatus.value = true;
      isFetchingLeaveStatusError.value = false;
    }

    final result = await leaveService.getLeaveStatus();

    result.fold(
      (failure) {
        isFetchingLeaveStatus.value = false;
        isFetchingLeaveStatusError.value = true;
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

  /// Searches for leave requests based on the given index and query.
  /// - [index]: Determines whether to search in upcoming or past leave requests.
  ///   - `0`: Searches in upcoming leave requests.
  ///   - `1`: Searches in past leave requests.
  /// - [query]: The search query entered by the user.
  void searchLeaveRequests(int index, String query) {
    debouncer.run(() {
      switch (index) {
        case 0:
          leaveReqSearchController.text = query;
          getUpcomingLeaveRequests();
          break;
        case 1:
          leaveReqSearchController.text = query;
          getPastLeaveRequests();
          break;
        default:
          break;
      }
    });
  }

  /// will return the entire leaves in the given date range
  /// if [viewAll] is true then will return leaves of employes under him
  Future<List<Request>> getAllLeaveInDateRange(
      {required String fromDate,
      required String toDate,
      List<String>? employeeIds,
      int? limit,
      bool showLoader = false,
      bool viewAll = false}) async {
    if (leavesrequests.isEmpty || showLoader) {
      isFetchingLeaveRequests.value = true;
    }
    final leavesFilterModel = LeavesFilterModel(
      fromDate: fromDate,
      toDate: toDate,
      viewAll: viewAll ? true : null,
      filterBy: 'all',
      employeeIds: employeeIds,
    );
    // List<Request> request = [];

    final result = await leaveService.getLeaveRequests(
        leavesFilter: leavesFilterModel,
        paginationQuery:
            limit != null ? PaginationQuery(page: 1, pageSize: limit) : null);

    result.fold(
      (failure) => leavesrequests.value = [],
      (success) {
        leavesrequests.value = success.requests ?? <Request>[];
      },
    );
    isFetchingLeaveRequests.value = false;
    return leavesrequests;
  }
}
