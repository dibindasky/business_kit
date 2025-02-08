import 'package:json_annotation/json_annotation.dart';

part 'sick.g.dart';

@JsonSerializable()
class Sick {
  int? taken;
  int? available;

  Sick({this.taken, this.available});

  factory Sick.fromJson(Map<String, dynamic> json) => _$SickFromJson(json);

  Map<String, dynamic> toJson() => _$SickToJson(this);
}
