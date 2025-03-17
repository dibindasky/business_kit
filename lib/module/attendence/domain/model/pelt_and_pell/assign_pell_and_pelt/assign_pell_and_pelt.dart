import 'package:json_annotation/json_annotation.dart';

part 'assign_pell_and_pelt.g.dart';

@JsonSerializable()
class AssignPellAndPelt {
  @JsonKey(name: 'pell_pelt_id')
  String? pellPeltId;

  @JsonKey(name: 'employee_ids')
  List<String>? employeeIds;

  @JsonKey(name: 'branch_id')
  String? branchId;

  AssignPellAndPelt({this.pellPeltId, this.employeeIds, this.branchId});

  factory AssignPellAndPelt.fromJson(Map<String, dynamic> json) {
    return _$AssignPellAndPeltFromJson(json);
  }

  Map<String, dynamic> toJson() => _$AssignPellAndPeltToJson(this);

  AssignPellAndPelt copyWith({
    String? pellPeltId,
    List<String>? employeeIds,
    String? branchId,
  }) {
    return AssignPellAndPelt(
      pellPeltId: pellPeltId ?? this.pellPeltId,
      employeeIds: employeeIds ?? this.employeeIds,
      branchId: branchId ?? this.branchId,
    );
  }
}
