import 'package:json_annotation/json_annotation.dart';

part 'clock_out_model.g.dart';

@JsonSerializable()
class ClockOutModel {
  @JsonKey(name: 'logout_location')
  List<String>? logoutLocation;

  ClockOutModel({this.logoutLocation});

  factory ClockOutModel.fromJson(Map<String, dynamic> json) {
    return _$ClockOutModelFromJson(json);
  }

  Map<String, dynamic> toJson() => _$ClockOutModelToJson(this);
}
