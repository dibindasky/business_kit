import 'package:json_annotation/json_annotation.dart';

part 'leave_cancel_model.g.dart';

@JsonSerializable()
class LeaveCancelModel {
  @JsonKey(name: 'request_id')
  String? requestId;
  @JsonKey(name: 'cancelled_dates')
  List<String>? cancelledDates;

  LeaveCancelModel({this.requestId, this.cancelledDates});

  factory LeaveCancelModel.fromJson(Map<String, dynamic> json) {
    return _$LeaveCancelModelFromJson(json);
  }

  // Map<String, dynamic> toJson() => _$LeaveCancelModelToJson(this);

  Map<String, dynamic> toJson() {
    Map<String, dynamic> data = {};
    if (requestId != null) data['request_id'] = requestId;
    if (cancelledDates != null && cancelledDates!.isNotEmpty) {
      data['cancelled_dates'] = cancelledDates;
    }
    return data;
  }
}
