import 'package:json_annotation/json_annotation.dart';

part 'working_hours.g.dart';

@JsonSerializable()
class WorkingHours {
  @JsonKey(name: 'from_time')
  String? fromTime;
  @JsonKey(name: 'to_time')
  String? toTime;

  WorkingHours({this.fromTime, this.toTime});

  factory WorkingHours.fromJson(Map<String, dynamic> json) {
    return _$WorkingHoursFromJson(json);
  }

  Map<String, dynamic> toJson() => _$WorkingHoursToJson(this);

  WorkingHours copyWith({
    String? fromTime,
    String? toTime,
  }) {
    return WorkingHours(
      fromTime: fromTime ?? this.fromTime,
      toTime: toTime ?? this.toTime,
    );
  }
}
