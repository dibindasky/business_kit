import 'package:json_annotation/json_annotation.dart';

part 'available_pell_and_pelt.g.dart';

@JsonSerializable()
class AvailablePellAndPelt {
  String? shift;
  @JsonKey(name: 'login_time')
  String? loginTime;
  @JsonKey(name: 'logout_time')
  String? logoutTime;
  @JsonKey(name: 'buffer_time')
  String? bufferTime;
  @JsonKey(name: 'work_mode')
  String? workMode;
  @JsonKey(name: 'is_default')
  bool? isDefault;
  @JsonKey(name: 'location_coordinates')
  List<String>? locationCoordinates;
  @JsonKey(name: 'from_date')
  String? fromDate;
  @JsonKey(name: 'to_date')
  String? toDate;
  @JsonKey(name: 'top_priority')
  bool? topPriority;
  @JsonKey(name: '_id')
  String? id;

  AvailablePellAndPelt({
    this.shift,
    this.loginTime,
    this.logoutTime,
    this.bufferTime,
    this.workMode,
    this.isDefault,
    this.locationCoordinates,
    this.fromDate,
    this.toDate,
    this.topPriority,
    this.id,
  });

  factory AvailablePellAndPelt.fromJson(Map<String, dynamic> json) {
    return _$AvailablePellAndPeltFromJson(json);
  }

  Map<String, dynamic> toJson() => _$AvailablePellAndPeltToJson(this);
}
