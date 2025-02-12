// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'branch_detail.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

BranchDetail _$BranchDetailFromJson(Map<String, dynamic> json) => BranchDetail(
      id: json['_id'] as String?,
      // branchLocation: json['branch_location'],
      branchAddress: json['branch_address'] as String?,
    );

Map<String, dynamic> _$BranchDetailToJson(BranchDetail instance) =>
    <String, dynamic>{
      '_id': instance.id,
      // 'branch_location': instance.branchLocation,
      'branch_address': instance.branchAddress,
    };
