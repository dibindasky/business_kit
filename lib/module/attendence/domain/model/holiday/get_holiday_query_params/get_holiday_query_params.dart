import 'package:json_annotation/json_annotation.dart';

part 'get_holiday_query_params.g.dart';

@JsonSerializable()
class GetHolidayQueryParams {
  @JsonKey(name: 'start_date')
  String? startDate;
  @JsonKey(name: 'end_date')
  String? endDate;

  GetHolidayQueryParams({this.startDate, this.endDate});

  factory GetHolidayQueryParams.fromJson(Map<String, dynamic> json) {
    return _$GetHolidayQueryParamsFromJson(json);
  }

  Map<String, dynamic> toJson() => _$GetHolidayQueryParamsToJson(this);
}
