import 'package:bizkit/core/model/failure/failure.dart';
import 'package:bizkit/module/attendence/domain/model/team/my_team_response/my_team_response.dart';
import 'package:bizkit/module/attendence/domain/model/team/team_time_sheet_response/team_time_sheet_response.dart';
import 'package:dartz/dartz.dart';

abstract class TeamRepo {
  /// get all team members.
  /// * if team head will retrun the team members and recursevely members under the team members
  /// * if a team memebr will return the team members
  Future<Either<Failure, TeamTimeSheetResponse>> getTeam();

  /// will return the teams that user is a part of
  Future<Either<Failure, MyTeamResponse>> getMyTeams();
}
