// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'my_team_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

MyTeamResponse _$MyTeamResponseFromJson(Map<String, dynamic> json) =>
    MyTeamResponse(
      teams: (json['teams'] as List<dynamic>?)
          ?.map((e) => Team.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$MyTeamResponseToJson(MyTeamResponse instance) =>
    <String, dynamic>{
      'teams': instance.teams,
    };
