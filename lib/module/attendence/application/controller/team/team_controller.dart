import 'package:bizkit/core/dipendency/di/dipendency_injection.dart';
import 'package:bizkit/module/attendence/data/service/team/team_service.dart';
import 'package:bizkit/module/attendence/domain/model/team/team_time_sheet_response/team_member.dart';
import 'package:bizkit/module/attendence/domain/repository/service/team_repo.dart';
import 'package:get/get.dart';

class TeamController extends GetxController {
  /// team service functions
  TeamRepo teamService = getIt<TeamService>();

  /// team list of the employee
  RxList<TeamMember> teamMembers = <TeamMember>[].obs;

  /// loader for fetching team list
  RxBool teamListLoader = false.obs;

  /// error in fetching team list
  RxBool errorTeamListFetching = false.obs;

  /// get employee team list
  Future<void> getTeam({bool refresh = false}) async {
    if (refresh || teamMembers.isEmpty) {
      teamListLoader.value = true;
    }
    errorTeamListFetching.value = false;
    final result = await teamService.getTeam();
    result.fold((l) => errorTeamListFetching.value = true, (r) {
      teamMembers.value = r.teamMembers ?? <TeamMember>[];
    });
    print('team lists => ${teamMembers.length}');
    teamListLoader.value = false;
  }
}
