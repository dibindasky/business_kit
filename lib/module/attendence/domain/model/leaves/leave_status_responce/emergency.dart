import 'package:json_annotation/json_annotation.dart';

part 'emergency.g.dart';

@JsonSerializable()
class Emergency {
  int? taken;
  int? available;

  Emergency({this.taken, this.available});

  factory Emergency.fromJson(Map<String, dynamic> json) {
    return _$EmergencyFromJson(json);
  }

  Map<String, dynamic> toJson() => _$EmergencyToJson(this);
}
