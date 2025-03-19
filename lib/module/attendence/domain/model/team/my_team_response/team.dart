import 'package:json_annotation/json_annotation.dart';

import '../team_time_sheet_response/team_member.dart';

part 'team.g.dart';

@JsonSerializable()
class Team {
  @JsonKey(name: 'team_id')
  String? teamId;
  @JsonKey(name: 'team_name')
  String? teamName;
  @JsonKey(name: 'team_head')
  TeamMember? teamHead;
  @JsonKey(name: 'team_members')
  List<TeamMember>? teamMembers;

  Team({this.teamId, this.teamName, this.teamHead, this.teamMembers});

  factory Team.fromJson(Map<String, dynamic> json) => _$TeamFromJson(json);

  Map<String, dynamic> toJson() => _$TeamToJson(this);

  Team copyWith({
    String? teamId,
    String? teamName,
    TeamMember? teamHead,
    List<TeamMember>? teamMembers,
  }) {
    return Team(
      teamId: teamId ?? this.teamId,
      teamName: teamName ?? this.teamName,
      teamHead: teamHead ?? this.teamHead,
      teamMembers: teamMembers ?? this.teamMembers,
    );
  }
}
