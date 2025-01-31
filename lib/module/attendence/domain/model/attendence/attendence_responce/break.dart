import 'package:json_annotation/json_annotation.dart';

part 'break.g.dart';

@JsonSerializable()
class Break {
  @JsonKey(name: '_id')
  String? id;
  @JsonKey(name: 'break_out_time')
  String? breakOutTime;
  String? label;
  @JsonKey(name: 'break_in_time')
  String? breakInTime;

  Break({this.id, this.breakOutTime, this.label, this.breakInTime});

  factory Break.fromJson(Map<String, dynamic> json) => _$BreakFromJson(json);

  Map<String, dynamic> toJson() => _$BreakToJson(this);
}
