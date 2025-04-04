import 'package:json_annotation/json_annotation.dart';

part 'clock_in_model.g.dart';

@JsonSerializable()
class ClockInModel {
  @JsonKey(name: 'login_location')
  List<String>? loginLocation;
  @JsonKey(name: 'location_string')
  String? locationString;
  @JsonKey(name: 'selected_work_mode')
  String? selectedWorkMode;
  @JsonKey(name: 'late_login_reason')
  String? lateLoginReason;

  ClockInModel(
      {this.loginLocation,
      this.locationString,
      this.selectedWorkMode,
      this.lateLoginReason});

  factory ClockInModel.fromJson(Map<String, dynamic> json) {
    return _$ClockInModelFromJson(json);
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = {};
    if (loginLocation != null && loginLocation!.isNotEmpty) {
      data['login_location'] = loginLocation;
    }
    if (locationString != null && locationString!.isNotEmpty) {
      data['location_string'] = locationString;
    }
    if (selectedWorkMode != null && selectedWorkMode!.isNotEmpty) {
      data['selected_work_mode'] = selectedWorkMode;
    }
    if (lateLoginReason != null && lateLoginReason!.isNotEmpty) {
      data['late_login_reason'] = lateLoginReason;
    }
    return data;
  }
  // Map<String, dynamic> toJson() => _$ClockInModelToJson(this);
}
