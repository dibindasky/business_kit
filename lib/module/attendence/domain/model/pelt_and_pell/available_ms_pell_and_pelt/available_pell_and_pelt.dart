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
  @JsonKey(name: '_id')
  String? id;
  @JsonKey(name: 'from_date')
  String? fromDate;
  @JsonKey(name: 'to_date')
  String? toDate;
  @JsonKey(name: 'top_priority')
  bool? topPriority;
  @JsonKey(name: 'location_required')
  bool? locationRequired;
  @JsonKey(name: 'expected_location_string')
  String? expectedLocationString;

  AvailablePellAndPelt({
    this.shift,
    this.loginTime,
    this.logoutTime,
    this.bufferTime,
    this.workMode,
    this.isDefault,
    this.locationCoordinates,
    this.id,
    this.fromDate,
    this.toDate,
    this.topPriority,
    this.locationRequired,
    this.expectedLocationString,
  });

  factory AvailablePellAndPelt.fromJson(Map<String, dynamic> json) {
    return _$AvailablePellAndPeltFromJson(json);
  }

  Map<String, dynamic> toJson() => _$AvailablePellAndPeltToJson(this);

  AvailablePellAndPelt copyWith({
    String? shift,
    String? loginTime,
    String? logoutTime,
    String? bufferTime,
    String? workMode,
    bool? isDefault,
    List<String>? locationCoordinates,
    String? id,
    String? fromDate,
    String? toDate,
    bool? topPriority,
    bool? locationRequired,
    String? expectedLocationString,
  }) {
    return AvailablePellAndPelt(
      shift: shift ?? this.shift,
      loginTime: loginTime ?? this.loginTime,
      logoutTime: logoutTime ?? this.logoutTime,
      bufferTime: bufferTime ?? this.bufferTime,
      workMode: workMode ?? this.workMode,
      isDefault: isDefault ?? this.isDefault,
      locationCoordinates: locationCoordinates ?? this.locationCoordinates,
      id: id ?? this.id,
      fromDate: fromDate ?? this.fromDate,
      toDate: toDate ?? this.toDate,
      topPriority: topPriority ?? this.topPriority,
      locationRequired: locationRequired ?? this.locationRequired,
      expectedLocationString:
          expectedLocationString ?? this.expectedLocationString,
    );
  }
}
