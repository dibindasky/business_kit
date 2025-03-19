// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'team.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

Team _$TeamFromJson(Map<String, dynamic> json) => Team(
      teamId: json['team_id'] as String?,
      teamName: json['team_name'] as String?,
      teamHead: json['team_head'] == null
          ? null
          : TeamMember.fromJson(json['team_head'] as Map<String, dynamic>),
      teamMembers: (json['team_members'] as List<dynamic>?)
          ?.map((e) => TeamMember.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$TeamToJson(Team instance) => <String, dynamic>{
      'team_id': instance.teamId,
      'team_name': instance.teamName,
      'team_head': instance.teamHead,
      'team_members': instance.teamMembers,
    };
