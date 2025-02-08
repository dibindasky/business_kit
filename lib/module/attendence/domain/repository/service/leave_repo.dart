import 'package:bizkit/core/model/failure/failure.dart';
import 'package:bizkit/core/model/pagination_query/pagination_query.dart';
import 'package:bizkit/module/attendence/domain/model/leaves/leave_cancel_model/leave_cancel_model.dart';
import 'package:bizkit/module/attendence/domain/model/leaves/leave_request_model/leave_request_model.dart';
import 'package:bizkit/module/attendence/domain/model/leaves/leave_request_success_responce/leave_request_success_responce.dart';
import 'package:bizkit/module/attendence/domain/model/leaves/leave_status_responce/leave_status_responce.dart';
import 'package:bizkit/module/attendence/domain/model/leaves/leaves_filter_model/leaves_filter_model.dart';
import 'package:bizkit/module/attendence/domain/model/leaves/leaves_responce/leaves_responce.dart';
import 'package:bizkit/module/task/domain/model/success_responce/success_responce.dart';
import 'package:dartz/dartz.dart';

abstract class LeaveRepo {
  /// Leave Request
  Future<Either<Failure, LeaveRequestSuccessResponce>> leaveRequest(
      {required LeaveRequestModel leaveRequestModel});

  /// Leave Cancel
  Future<Either<Failure, SuccessResponce>> leaveCancel(
      {required LeaveCancelModel leaveCancelModel});

  /// Get Leave Status
  Future<Either<Failure, LeaveStatusResponce>> getLeaveStatus();

  /// Get Leave Requests
  Future<Either<Failure, LeavesResponce>> getLeaveRequests({
    required LeavesFilterModel leavesFilter,
    required PaginationQuery paginationQuery,
  });
}
