import 'package:json_annotation/json_annotation.dart';

part 'clock_in_model.g.dart';

@JsonSerializable()
class ClockInModel {
  @JsonKey(name: 'login_location')
  List<String>? loginLocation;

  ClockInModel({this.loginLocation});

  factory ClockInModel.fromJson(Map<String, dynamic> json) {
    return _$ClockInModelFromJson(json);
  }

  Map<String, dynamic> toJson() => _$ClockInModelToJson(this);
}
