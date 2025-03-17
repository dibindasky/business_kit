// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'assign_pell_and_pelt.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

AssignPellAndPelt _$AssignPellAndPeltFromJson(Map<String, dynamic> json) =>
    AssignPellAndPelt(
      pellPeltId: json['pell_pelt_id'] as String?,
      employeeIds: (json['employee_ids'] as List<dynamic>?)
          ?.map((e) => e as String)
          .toList(),
      branchId: json['branch_id'] as String?,
    );

Map<String, dynamic> _$AssignPellAndPeltToJson(AssignPellAndPelt instance) =>
    <String, dynamic>{
      'pell_pelt_id': instance.pellPeltId,
      'employee_ids': instance.employeeIds,
      'branch_id': instance.branchId,
    };
