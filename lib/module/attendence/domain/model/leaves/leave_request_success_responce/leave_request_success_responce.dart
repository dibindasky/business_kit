import 'package:json_annotation/json_annotation.dart';

part 'leave_request_success_responce.g.dart';

@JsonSerializable()
class LeaveRequestSuccessResponce {
  String? message;
  @JsonKey(name: 'request_id')
  String? requestId;

  LeaveRequestSuccessResponce({this.message, this.requestId});

  factory LeaveRequestSuccessResponce.fromJson(Map<String, dynamic> json) {
    return _$LeaveRequestSuccessResponceFromJson(json);
  }

  Map<String, dynamic> toJson() => _$LeaveRequestSuccessResponceToJson(this);
}
