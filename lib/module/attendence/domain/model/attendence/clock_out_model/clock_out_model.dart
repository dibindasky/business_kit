import 'package:json_annotation/json_annotation.dart';

part 'clock_out_model.g.dart';

@JsonSerializable()
class ClockOutModel {
  @JsonKey(name: 'logout_location')
  List<String>? logoutLocation;
  @JsonKey(name: 'login_id')
  String? loginId;
  @JsonKey(name: 'logout_location_string')
  String? logoutLocationString;

  ClockOutModel({this.logoutLocation, this.loginId, this.logoutLocationString});

  factory ClockOutModel.fromJson(Map<String, dynamic> json) {
    return _$ClockOutModelFromJson(json);
  }

  Map<String, dynamic> toJson() => _$ClockOutModelToJson(this);
}
