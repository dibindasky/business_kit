import 'package:json_annotation/json_annotation.dart';

part 'leaves_filter_model.g.dart';

@JsonSerializable()
class LeavesFilterModel {
  @JsonKey(name: 'from_date')
  String? fromDate;
  @JsonKey(name: 'to_date')
  String? toDate;

  LeavesFilterModel({this.fromDate, this.toDate});

  factory LeavesFilterModel.fromJson(Map<String, dynamic> json) {
    return _$LeavesFilterModelFromJson(json);
  }

  Map<String, dynamic> toJson() => _$LeavesFilterModelToJson(this);
}
