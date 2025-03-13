import 'package:json_annotation/json_annotation.dart';

part 'leave_approve_or_reject.g.dart';

@JsonSerializable()
class LeaveApproveOrReject {
  @JsonKey(name: 'request_id')
  String? requestId;
  String? status;
  @JsonKey(name: 'rejected_reason')
  String? rejectedReason;

  LeaveApproveOrReject({
    this.requestId,
    this.status,
    this.rejectedReason,
  });

  factory LeaveApproveOrReject.fromJson(Map<String, dynamic> json) {
    return _$LeaveApproveOrRejectFromJson(json);
  }

  // Map<String, dynamic> toJson() => _$LeaveApproveOrRejectToJson(this);

  Map<String, dynamic> toJson() {
    Map<String, dynamic> data = {};
    if (requestId != null) data['request_id'] = requestId;
    if (status != null) data['status'] = status;
    if (rejectedReason != null && rejectedReason!.isNotEmpty) {
      data['rejected_reason'] = rejectedReason;
    }

    return data;
  }
}
