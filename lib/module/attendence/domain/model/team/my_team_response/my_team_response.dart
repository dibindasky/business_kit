import 'package:json_annotation/json_annotation.dart';

import 'team.dart';

part 'my_team_response.g.dart';

@JsonSerializable()
class MyTeamResponse {
  List<Team>? teams;

  MyTeamResponse({this.teams});

  factory MyTeamResponse.fromJson(Map<String, dynamic> json) {
    return _$MyTeamResponseFromJson(json);
  }

  Map<String, dynamic> toJson() => _$MyTeamResponseToJson(this);

  MyTeamResponse copyWith({
    List<Team>? teams,
  }) {
    return MyTeamResponse(
      teams: teams ?? this.teams,
    );
  }
}
