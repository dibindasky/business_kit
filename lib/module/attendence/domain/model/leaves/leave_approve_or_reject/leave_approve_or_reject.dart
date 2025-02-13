import 'package:json_annotation/json_annotation.dart';

part 'leave_approve_or_reject.g.dart';

@JsonSerializable()
class LeaveApproveOrReject {
  @JsonKey(name: 'request_id')
  String? requestId;
  String? status;

  LeaveApproveOrReject({this.requestId, this.status});

  factory LeaveApproveOrReject.fromJson(Map<String, dynamic> json) {
    return _$LeaveApproveOrRejectFromJson(json);
  }

  Map<String, dynamic> toJson() => _$LeaveApproveOrRejectToJson(this);
}
