import 'package:json_annotation/json_annotation.dart';

import 'holiday.dart';

part 'holidays_responce.g.dart';

@JsonSerializable()
class HolidaysResponce {
  List<Holiday>? holidays;

  HolidaysResponce({this.holidays});

  factory HolidaysResponce.fromJson(Map<String, dynamic> json) {
    return _$HolidaysResponceFromJson(json);
  }

  Map<String, dynamic> toJson() => _$HolidaysResponceToJson(this);
}
