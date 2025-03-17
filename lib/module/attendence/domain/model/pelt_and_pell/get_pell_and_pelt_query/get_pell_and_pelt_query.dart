import 'package:json_annotation/json_annotation.dart';

part 'get_pell_and_pelt_query.g.dart';

@JsonSerializable()
class GetPellAndPeltQuery {
  @JsonKey(name: 'status_type')
  String? statusType;

  @JsonKey(name: 'employee_id')
  String? employeeId;

  GetPellAndPeltQuery({this.statusType, this.employeeId});

  factory GetPellAndPeltQuery.fromJson(Map<String, dynamic> json) {
    return _$GetPellAndPeltQueryFromJson(json);
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = {};
    if (statusType != null && statusType!.isNotEmpty) {
      data['status_type'] = statusType;
    }
    if (employeeId != null && employeeId!.isNotEmpty) {
      data['employee_id'] = employeeId;
    }
    return data;
  }

  GetPellAndPeltQuery copyWith({
    String? statusType,
    String? employeeId,
  }) {
    return GetPellAndPeltQuery(
      statusType: statusType ?? this.statusType,
      employeeId: employeeId ?? this.employeeId,
    );
  }
}
