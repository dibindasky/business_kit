import 'package:json_annotation/json_annotation.dart';

part 'break_request_model.g.dart';

@JsonSerializable()
class BreakRequestModel {
  String? label;
  @JsonKey(name: 'break_id')
  String? breakId;

  BreakRequestModel({this.label, this.breakId});

  factory BreakRequestModel.fromJson(Map<String, dynamic> json) {
    return _$BreakRequestModelFromJson(json);
  }

  Map<String, dynamic> toJson() {
    // use generated function if necessary
    // return _$BreakRequestModelToJson(this);
    Map<String, dynamic> map = {};
    if (label != null) map['label'] = label;
    if (breakId != null) map['break_id'] = breakId;
    return map;
  }

  BreakRequestModel copyWith({
    String? label,
    String? breakId,
  }) {
    return BreakRequestModel(
      label: label ?? this.label,
      breakId: breakId ?? this.breakId,
    );
  }
}
