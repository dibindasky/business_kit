import 'package:bizkit/core/dipendency/di/dipendency_injection.dart';
import 'package:bizkit/module/attendence/data/service/attendance/attendence_service.dart';
import 'package:bizkit/module/attendence/data/service/team/team_service.dart';
import 'package:bizkit/module/attendence/domain/model/attendence/attendence_model/attendence_model.dart';
import 'package:bizkit/module/attendence/domain/model/attendence/attendence_responce/attendance_record.dart';
import 'package:bizkit/module/attendence/domain/model/attendence/attendence_responce/attendence_responce.dart';
import 'package:bizkit/module/attendence/domain/model/team/team_time_sheet_response/team_member.dart';
import 'package:bizkit/module/attendence/domain/repository/service/attendence_repo.dart';
import 'package:bizkit/module/attendence/domain/repository/service/team_repo.dart';
import 'package:bizkit/service/secure_storage/flutter_secure_storage.dart';
import 'package:bizkit/utils/intl/intl_date_formater.dart';
import 'package:get/get.dart';

class TeamController extends GetxController {
  /// team service functions
  TeamRepo teamService = getIt<TeamService>();
  AttendenceRepo attendenceService = AttendenceService();

  /// team list of the employee
  RxList<TeamMember> teamMembers = <TeamMember>[].obs;
  List<TeamMember> totalTeamMembers = [];

  /// loader for fetching team list
  RxBool teamListLoader = false.obs;

  /// error in fetching team list
  RxBool errorTeamListFetching = false.obs;

  /// selected team member
  Rx<TeamMember> selectedTeamMember = TeamMember().obs;

  /// attendence response with date as key and [AttendenceResponce] as value
  RxList<AttendenceResponce> attendenceList = <AttendenceResponce>[].obs;

  RxBool attendanceListLoading = false.obs;

  /// for sorting time sheet
  List<String> timeSheetSortOptions = <String>[
    'Last Week',
    'Last Month',
    'Last Two Month',
  ];

  /// selected Time sheet Sort option from [timeSheetSortOptions]
  RxString selectedTimeSheetSortOption = 'Last Week'.obs;

  /// selected date range for attendance timesheet
  Rx<DateTime> firstDate = DateTime.now().subtract(const Duration(days: 6)).obs,
      lastDate = DateTime.now().obs;

  /// change time sheet option
  void changeTimeSheetSort(String? value) {
    if (value == null) return;
    selectedTimeSheetSortOption.value = value;
    getTeamMemberAttendance(value: selectedTeamMember.value);
  }

  /// get employee team list
  Future<void> getTeam({bool refresh = false}) async {
    if (refresh || teamMembers.isEmpty) {
      teamListLoader.value = true;
    }
    errorTeamListFetching.value = false;
    final result = await teamService.getTeam();
    result.fold((l) => errorTeamListFetching.value = true, (r) {
      teamMembers.value = r.teamMembers ?? <TeamMember>[];
      totalTeamMembers = r.teamMembers ?? [];
    });
    teamListLoader.value = false;
  }

  void searchTeamMember(String? value) {
    if (value == null) return;
    if (value == '') {
      teamMembers.value = totalTeamMembers;
      return;
    }
    value = value.toLowerCase();
    teamMembers.value = totalTeamMembers
        .where((e) =>
            ((e.name ?? '').toLowerCase()).contains(value!) ||
            ((e.designation ?? '').toLowerCase()).contains(value) ||
            ((e.email ?? '').toLowerCase()).contains(value))
        .toList();
  }

  Future<void> getTeamMemberAttendance({required TeamMember value}) async {
    selectedTeamMember.value = value;
    attendanceListLoading.value = true;
    lastDate.value = DateTime.now();
    AttendenceModel model = AttendenceModel(
        employeeId: selectedTeamMember.value.employeeId,
        toDate: DateTimeFormater.dateTimeFormat(lastDate.value));
    switch (selectedTimeSheetSortOption.value) {
      case 'Last Week':
        model.page = 1;
        model.pageSize = 10;
        firstDate.value = DateTime.now().subtract(const Duration(days: 6));
        model.fromDate = DateTimeFormater.dateTimeFormat(firstDate.value);
        fetchTimeSheet(attendenceModel: model);
        break;
      case 'Last Month':
        model.page = 1;
        model.pageSize = 30;
        firstDate.value = DateTime.now().subtract(const Duration(days: 30));
        model.fromDate = DateTimeFormater.dateTimeFormat(firstDate.value);
        fetchTimeSheet(attendenceModel: model);
        break;
      case 'Last Two Month':
        model.page = 1;
        model.pageSize = 60;
        firstDate.value = DateTime.now().subtract(const Duration(days: 60));
        model.fromDate = DateTimeFormater.dateTimeFormat(firstDate.value);
        fetchTimeSheet(attendenceModel: model);
        break;
      default:
    }
  }

  Future<void> fetchTimeSheet(
      {required AttendenceModel attendenceModel}) async {
    final result = await attendenceService.getAttendenceList(
        attendenceModel: attendenceModel);

    result.fold(
      (failure) {
        attendanceListLoading.value = false;
      },
      (success) {
        success.sort((a, b) {
          final dateA = DateTime.tryParse(a.date ?? '') ?? DateTime(0);
          final dateB = DateTime.tryParse(b.date ?? '') ?? DateTime(0);
          return dateB.compareTo(dateA);
        });
        attendenceList.value = success;
        attendanceListLoading.value = false;
      },
    );
  }
}
