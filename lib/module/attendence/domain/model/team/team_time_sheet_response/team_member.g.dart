// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'team_member.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

TeamMember _$TeamMemberFromJson(Map<String, dynamic> json) => TeamMember(
      name: json['name'] as String?,
      email: json['email'] as String?,
      profilePicture: json['profile_picture'],
      employeeId: json['employee_id'] as String?,
      designation: json['designation'] as String?,
    );

Map<String, dynamic> _$TeamMemberToJson(TeamMember instance) =>
    <String, dynamic>{
      'name': instance.name,
      'email': instance.email,
      'profile_picture': instance.profilePicture,
      'employee_id': instance.employeeId,
      'designation': instance.designation,
    };
