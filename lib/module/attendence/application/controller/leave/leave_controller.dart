import 'package:bizkit/core/model/pagination_query/pagination_query.dart';
import 'package:bizkit/module/attendence/data/service/leave/leave_service.dart';
import 'package:bizkit/module/attendence/domain/model/leaves/leave_cancel_model/leave_cancel_model.dart';
import 'package:bizkit/module/attendence/domain/model/leaves/leave_request_model/leave_request_model.dart';
import 'package:bizkit/module/attendence/domain/model/leaves/leave_status_responce/leave_stats.dart';
import 'package:bizkit/module/attendence/domain/model/leaves/leaves_filter_model/leaves_filter_model.dart';
import 'package:bizkit/module/attendence/domain/model/leaves/leaves_responce/request.dart';
import 'package:bizkit/utils/constants/colors.dart';
import 'package:bizkit/utils/constants/constant.dart';
import 'package:bizkit/utils/snackbar/flutter_toast.dart';
import 'package:get/get.dart';

import '../../../domain/repository/service/leave_repo.dart';

class LeaveController extends GetxController {
  final LeaveRepo leaveService = LeaveService();

  @override
  void onInit() {
    getLeaveStatus();
    super.onInit();
  }

  // Loading variables
  RxBool isSubmittingLeaveRequest = false.obs;
  RxBool isCancellingLeave = false.obs;
  RxBool isFetchingLeaveRequests = false.obs;
  RxBool isFetchingLeaveStatus = false.obs;

  // Leave Request Id
  RxString leaveRequestId = ''.obs;

  RxList<Request> leaveRequests = <Request>[].obs;

  var leaveStatus = LeaveStats().obs;
  RxList leaveTypes = [].obs;

  Future<void> submitLeaveRequest(
      {required LeaveRequestModel leaveRequestModel}) async {
    isSubmittingLeaveRequest.value = true;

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
        showCustomToast(message: success.message ?? '');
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
    required LeavesFilterModel leavesFilter,
    required PaginationQuery paginationQuery,
  }) async {
    isFetchingLeaveRequests.value = true;

    final result = await leaveService.getLeaveRequests(
        leavesFilter: leavesFilter, paginationQuery: paginationQuery);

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

  Future<void> getLeaveStatus() async {
    isFetchingLeaveStatus.value = true;

    final result = await leaveService.getLeaveStatus();

    result.fold(
      (failure) {
        isFetchingLeaveStatus.value = false;
      },
      (success) {
        isFetchingLeaveStatus.value = false;

        leaveStatus.value = success.leaveStats ?? LeaveStats();
        leaveTypes.assignAll(leaveStatus.toJson().keys);
      },
    );
  }
}
