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

  Request({
    this.id,
    this.userId,
    this.employeeId,
    this.branchId,
    this.reason,
    this.status,
    this.leaveCategory,
    this.createdAt,
    this.fromDate,
    this.toDate,
    this.customDates,
    this.name,
    this.profilePicture,
    this.attachments,
  });

  factory Request.fromJson(Map<String, dynamic> json) {
    return _$RequestFromJson(json);
  }

  Map<String, dynamic> toJson() => _$RequestToJson(this);
}
