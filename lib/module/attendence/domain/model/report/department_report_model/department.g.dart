// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'department.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

Department _$DepartmentFromJson(Map<String, dynamic> json) => Department(
      department: json['department'] as String?,
      organization: json['organization'] as String?,
      workingHours: json['working_hours'] == null
          ? null
          : WorkingHours.fromJson(
              json['working_hours'] as Map<String, dynamic>),
      branch: json['branch'] as String?,
      id: json['_id'] as String?,
      branchDetails: (json['branch_details'] as List<dynamic>?)
          ?.map((e) => BranchDetail.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$DepartmentToJson(Department instance) =>
    <String, dynamic>{
      'department': instance.department,
      'organization': instance.organization,
      'working_hours': instance.workingHours,
      'branch': instance.branch,
      '_id': instance.id,
      'branch_details': instance.branchDetails,
    };
