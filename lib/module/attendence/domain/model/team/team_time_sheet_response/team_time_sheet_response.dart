import 'package:json_annotation/json_annotation.dart';

import 'team_member.dart';

part 'team_time_sheet_response.g.dart';

@JsonSerializable()
class TeamTimeSheetResponse {
  @JsonKey(name: 'team_members')
  List<TeamMember>? teamMembers;

  TeamTimeSheetResponse({this.teamMembers});

  factory TeamTimeSheetResponse.fromJson(Map<String, dynamic> json) {
    return _$TeamTimeSheetResponseFromJson(json);
  }

  Map<String, dynamic> toJson() => _$TeamTimeSheetResponseToJson(this);

  TeamTimeSheetResponse copyWith({
    List<TeamMember>? teamMembers,
  }) {
    return TeamTimeSheetResponse(
      teamMembers: teamMembers ?? this.teamMembers,
    );
  }
}
