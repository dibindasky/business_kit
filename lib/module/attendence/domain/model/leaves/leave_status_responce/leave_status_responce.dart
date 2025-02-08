import 'package:json_annotation/json_annotation.dart';

import 'leave_stats.dart';

part 'leave_status_responce.g.dart';

@JsonSerializable()
class LeaveStatusResponce {
  @JsonKey(name: 'leave_stats')
  LeaveStats? leaveStats;

  LeaveStatusResponce({this.leaveStats});

  factory LeaveStatusResponce.fromJson(Map<String, dynamic> json) {
    return _$LeaveStatusResponceFromJson(json);
  }

  Map<String, dynamic> toJson() => _$LeaveStatusResponceToJson(this);
}
