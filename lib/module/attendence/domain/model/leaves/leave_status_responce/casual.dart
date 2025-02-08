import 'package:json_annotation/json_annotation.dart';

part 'casual.g.dart';

@JsonSerializable()
class Casual {
  int? taken;
  int? available;

  Casual({this.taken, this.available});

  factory Casual.fromJson(Map<String, dynamic> json) {
    return _$CasualFromJson(json);
  }

  Map<String, dynamic> toJson() => _$CasualToJson(this);
}
