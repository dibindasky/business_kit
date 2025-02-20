import 'package:json_annotation/json_annotation.dart';

part 'holiday.g.dart';

@JsonSerializable()
class Holiday {
  String? date;
  List<String>? label;
  dynamic description;

  Holiday({this.date, this.label, this.description});

  factory Holiday.fromJson(Map<String, dynamic> json) {
    return _$HolidayFromJson(json);
  }

  Map<String, dynamic> toJson() => _$HolidayToJson(this);
}
