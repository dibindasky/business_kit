import 'package:json_annotation/json_annotation.dart';

import 'sent_request.dart';

part 'send_requests_responce.g.dart';

@JsonSerializable()
class SendRequestsResponce {
  @JsonKey(name: 'sent_requests')
  List<SentRequest>? sentRequests;
  int? count;

  SendRequestsResponce({this.sentRequests, this.count});

  factory SendRequestsResponce.fromJson(Map<String, dynamic> json) {
    return _$SendRequestsResponceFromJson(json);
  }

  Map<String, dynamic> toJson() => _$SendRequestsResponceToJson(this);
}
