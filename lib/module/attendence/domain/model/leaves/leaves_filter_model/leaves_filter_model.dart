import 'package:json_annotation/json_annotation.dart';

part 'leaves_filter_model.g.dart';

@JsonSerializable()
class LeavesFilterModel {
  @JsonKey(name: 'from_date')
  String? fromDate;
  @JsonKey(name: 'to_date')
  String? toDate;
  @JsonKey(name: 'view_all')
  bool? viewAll;
  @JsonKey(name: 'filter_by')
  String? filterBy;

  LeavesFilterModel({
    this.fromDate,
    this.toDate,
    this.viewAll,
    this.filterBy,
  });

  factory LeavesFilterModel.fromJson(Map<String, dynamic> json) {
    return _$LeavesFilterModelFromJson(json);
  }

  Map<String, dynamic> toJson() {
    Map<String, dynamic> data = {};
    if (fromDate != null) data['from_date'] = fromDate;
    if (toDate != null) data['to_date'] = toDate;
    if (viewAll != null) data['view_all'] = viewAll;
    if (filterBy != null) data['filter_by'] = filterBy;
    return data;
  }
}
