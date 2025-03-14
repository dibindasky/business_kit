// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'team_time_sheet_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

TeamTimeSheetResponse _$TeamTimeSheetResponseFromJson(
        Map<String, dynamic> json) =>
    TeamTimeSheetResponse(
      teamMembers: (json['team_members'] as List<dynamic>?)
          ?.map((e) => TeamMember.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$TeamTimeSheetResponseToJson(
        TeamTimeSheetResponse instance) =>
    <String, dynamic>{
      'team_members': instance.teamMembers,
    };
