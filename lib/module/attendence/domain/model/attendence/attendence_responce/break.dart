import 'package:bizkit/utils/intl/intl_date_formater.dart';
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

  factory Break.fromJson(Map<String, dynamic> json) {
    // return _$BreakFromJson(json);
    // custom form json
    return Break(
      id: json['_id'] as String?,
      breakOutTime: DateTimeFormater.convertHHMMutcToLocal(
          json['break_out_time'] as String?),
      label: json['label'] as String?,
      breakInTime: DateTimeFormater.convertHHMMutcToLocal(
          json['break_in_time'] as String?),
    );
  }

  Map<String, dynamic> toJson() => _$BreakToJson(this);
}
