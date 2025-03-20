// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'leaves_filter_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

LeavesFilterModel _$LeavesFilterModelFromJson(Map<String, dynamic> json) =>
    LeavesFilterModel(
      fromDate: json['from_date'] as String?,
      toDate: json['to_date'] as String?,
      viewAll: json['view_all'] as bool?,
      filterBy: json['filter_by'] as String?,
      searchTerm: json['search_term'] as String?,
      departmentId: json['department_id'] as String?,
      employeeIds: (json['employee_ids'] as List<dynamic>?)
          ?.map((e) => e.toString())
          .toList(),
    );

Map<String, dynamic> _$LeavesFilterModelToJson(LeavesFilterModel instance) =>
    <String, dynamic>{
      'from_date': instance.fromDate,
      'to_date': instance.toDate,
      'view_all': instance.viewAll,
      'filter_by': instance.filterBy,
      'search_term': instance.searchTerm,
      'department_id': instance.departmentId,
      'employee_ids': instance.employeeIds,
    };
