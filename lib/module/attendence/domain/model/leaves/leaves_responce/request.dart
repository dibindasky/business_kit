import 'package:bizkit/utils/intl/intl_date_formater.dart';
import 'package:flutter/material.dart';
import 'package:json_annotation/json_annotation.dart';

part 'request.g.dart';

@JsonSerializable()
class Request {
  @JsonKey(name: '_id')
  String? id;
  @JsonKey(name: 'user_id')
  String? userId;
  @JsonKey(name: 'employee_id')
  String? employeeId;
  @JsonKey(name: 'branch_id')
  String? branchId;
  String? reason;
  String? status;
  @JsonKey(name: 'leave_category')
  String? leaveCategory;
  @JsonKey(name: 'created_at')
  String? createdAt;
  @JsonKey(name: 'cancelled_dates')
  List<String>? cancelledDates;
  @JsonKey(name: 'from_date')
  String? fromDate;
  @JsonKey(name: 'custom_dates')
  List<String>? customDates;
  @JsonKey(name: 'to_date')
  String? toDate;
  String? name;
  @JsonKey(name: 'profile_picture')
  String? profilePicture;
  List<String>? attachments;
  @JsonKey(name: 'rejected_by_user_name')
  String? rejectedByUserName;
  @JsonKey(name: 'rejected_by_user_profile_picture')
  String? rejectedByUserProfilePicture;
  @JsonKey(name: 'approved_by_user_profile_picture')
  String? approvedByUserProfilePicture;
  @JsonKey(name: 'approved_by_user_name')
  String? approvedByUserName;
  @JsonKey(name: 'approved_by_employee_id')
  String? approvedByEmployeeId;
  @JsonKey(name: 'approved_by_user_id')
  String? approvedByUserId;
  @JsonKey(name: 'rejected_by_employee_id')
  String? rejectedByEmployeeId;
  @JsonKey(name: 'rejected_by_user_id')
  String? rejectedByUserId;
  @JsonKey(name: 'rejected_reason')
  String? rejectedReason;
  Request(
      {this.id,
      this.userId,
      this.employeeId,
      this.branchId,
      this.reason,
      this.status,
      this.leaveCategory,
      this.createdAt,
      this.cancelledDates,
      this.fromDate,
      this.toDate,
      this.customDates,
      this.name,
      this.profilePicture,
      this.attachments,
      this.rejectedByUserName,
      this.rejectedByUserProfilePicture,
      this.approvedByUserProfilePicture,
      this.approvedByUserName,
      this.approvedByEmployeeId,
      this.approvedByUserId,
      this.rejectedByEmployeeId,
      this.rejectedByUserId,
      this.rejectedReason});

  factory Request.fromJson(Map<String, dynamic> json) {
    var data = _$RequestFromJson(json);

    if (data.customDates != null && data.cancelledDates != null) {
      data.customDates!.removeWhere(
        (element) => data.cancelledDates!.contains(element),
      );
    }

    return data;
  }

  Map<String, dynamic> toJson() => _$RequestToJson(this);

  Request copyWith({
    String? id,
    String? userId,
    String? employeeId,
    String? branchId,
    String? reason,
    String? status,
    String? leaveCategory,
    String? createdAt,
    String? fromDate,
    String? toDate,
    List<String>? customDates,
    List<String>? cancelledDates,
    String? name,
    String? profilePicture,
    List<String>? attachments,
    String? rejectedByUserName,
    String? rejectedByUserProfilePicture,
    String? approvedByUserProfilePicture,
    String? approvedByUserName,
    String? approvedByEmployeeId,
    String? approvedByUserId,
    String? rejectedByEmployeeId,
    String? rejectedByUserId,
    String? rejectedReason,
  }) {
    return Request(
      id: id ?? this.id,
      userId: userId ?? this.userId,
      employeeId: employeeId ?? this.employeeId,
      branchId: branchId ?? this.branchId,
      reason: reason ?? this.reason,
      status: status ?? this.status,
      leaveCategory: leaveCategory ?? this.leaveCategory,
      createdAt: createdAt ?? this.createdAt,
      fromDate: fromDate ?? this.fromDate,
      toDate: toDate ?? this.toDate,
      customDates: customDates ?? this.customDates,
      cancelledDates: cancelledDates ?? this.cancelledDates,
      name: name ?? this.name,
      profilePicture: profilePicture ?? this.profilePicture,
      attachments: attachments ?? this.attachments,
      rejectedByUserName: rejectedByUserName ?? this.rejectedByUserName,
      rejectedByUserProfilePicture:
          rejectedByUserProfilePicture ?? this.rejectedByUserProfilePicture,
      approvedByUserProfilePicture:
          approvedByUserProfilePicture ?? this.approvedByUserProfilePicture,
      approvedByUserName: approvedByUserName ?? this.approvedByUserName,
      approvedByEmployeeId: approvedByEmployeeId ?? this.approvedByEmployeeId,
      approvedByUserId: approvedByUserId ?? this.approvedByUserId,
      rejectedByEmployeeId: rejectedByEmployeeId ?? this.rejectedByEmployeeId,
      rejectedByUserId: rejectedByUserId ?? this.rejectedByUserId,
      rejectedReason: rejectedReason ?? this.rejectedReason,
    );
  }

  int calculateAppliedDays() {
    if (fromDate != null && toDate != null) {
      return DateTime.parse(toDate ?? "")
              .difference(DateTime.parse(fromDate ?? ""))
              .inDays +
          1;
    } else if (customDates != null) {
      return customDates?.length ?? 0;
    }
    return 1;
  }

  /// Formats leave date string
  String formatLeaveDates() {
    String fromDateStr = fromDate ?? '';
    String toDateStr = toDate ?? '';
    List<String> customDates = this.customDates ?? [];

    try {
      if (fromDateStr.isNotEmpty && toDateStr.isNotEmpty) {
        return "${DateTimeFormater.formatDateOnly(fromDateStr)} to ${DateTimeFormater.formatDateOnly(toDateStr)}";
      } else if (customDates.isNotEmpty) {
        return customDates
            .map((date) => DateTimeFormater.formatDateOnly(date))
            .join(", ");
      } else if (fromDateStr.isNotEmpty) {
        return DateTimeFormater.formatDateOnly(fromDateStr);
      }
    } catch (e) {
      debugPrint("Error formatting leave dates: $e");
      return "Invalid Date";
    }
    return "Invalid Date";
  }

  bool hasLeaveStartDatePassed() {
    DateTime now = DateTime.now();
    DateTime? referenceDate;

    if (customDates != null && customDates!.isNotEmpty) {
      referenceDate = DateTime.tryParse(customDates!.first);
    } else if (fromDate != null) {
      referenceDate = DateTime.tryParse(fromDate!);
    } else {
      return false;
    }

    return (referenceDate != null && now.isAfter(referenceDate)) ||
        now.isAtSameMomentAs(referenceDate!);
  }
}
