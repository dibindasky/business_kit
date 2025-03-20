import 'package:bizkit/core/dipendency/di/dipendency_injection.dart';
import 'package:bizkit/module/attendence/application/controller/leave/leave_controller.dart';
import 'package:bizkit/module/attendence/data/service/attendance/attendence_service.dart';
import 'package:bizkit/module/attendence/data/service/team/team_service.dart';
import 'package:bizkit/module/attendence/domain/model/attendence/attendence_model/attendence_model.dart';
import 'package:bizkit/module/attendence/domain/model/attendence/attendence_responce/attendence_responce.dart';
import 'package:bizkit/module/attendence/domain/model/leaves/leaves_responce/request.dart';
import 'package:bizkit/module/attendence/domain/model/team/my_team_response/team.dart';
import 'package:bizkit/module/attendence/domain/model/team/team_time_sheet_response/team_member.dart';
import 'package:bizkit/module/attendence/domain/repository/service/attendence_repo.dart';
import 'package:bizkit/module/attendence/domain/repository/service/team_repo.dart';
import 'package:bizkit/utils/intl/intl_date_formater.dart';
import 'package:flutter/material.dart';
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

  /// my team attendance response
  RxList<AttendenceResponce> myTeamAttendenceList = <AttendenceResponce>[].obs;

  /// scroll controller for team attendance paginations list
  final ScrollController teamAttendanceListContoller = ScrollController();

  RxBool attendanceListLoading = false.obs;

  /// for sorting time sheet
  List<String> timeSheetSortOptions = <String>[
    'Last Week',
    'Last Month',
    'Last Two Month',
  ];

  /// selected date for the team attendance view
  Rx<DateTime> selectedDateForTeamAttendance = DateTime.now().obs;

  int pageTeamAttendance = 1, pageLimit = 10;

  RxBool teamAttendanceLoading = false.obs;
  RxBool teamAttendanceLoadMore = false.obs;
  RxBool teamLeavesLoadingLoading = false.obs;
  RxMap<String, List<Request>> leavesOfEmp = <String, List<Request>>{}.obs;

  /// selected Time sheet Sort option from [timeSheetSortOptions]
  RxString selectedTimeSheetSortOption = 'Last Week'.obs;

  /// selected date range for attendance timesheet
  Rx<DateTime> firstDate = DateTime.now().subtract(const Duration(days: 6)).obs,
      lastDate = DateTime.now().obs;

  /// my teams
  RxList<Team> myTeams = <Team>[].obs;

  /// selected team
  Rx<Team> selectedTeam = Team().obs;

  /// my team list loading, error
  RxBool myTeamListLoading = false.obs, myTeamListError = false.obs;

  @override
  void onInit() {
    teamAttendanceListContoller.addListener(teamAttendanceScrollListener);
    super.onInit();
  }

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

  /// get my team list
  Future<void> getMyTeam({bool refresh = false}) async {
    if (refresh || myTeams.isEmpty) {
      myTeamListLoading.value = true;
    }
    myTeamListError.value = false;
    final result = await teamService.getMyTeams();
    result.fold((l) => myTeamListError.value = true, (r) {
      myTeams.value = r.teams ?? <Team>[];
    });
    myTeamListLoading.value = false;
  }

  /// Scroll listener for past leaves pagination
  void teamAttendanceScrollListener() {
    if (teamAttendanceListContoller.position.pixels ==
        teamAttendanceListContoller.position.maxScrollExtent) {
      getMyTeamAttendance(loadMore: true);
    }
  }

  /// get team attendance
  Future<void> getMyTeamAttendance(
      {Team? team, DateTime? date, bool loadMore = false}) async {
    if (!loadMore &&
        (team?.teamId != selectedTeam.value.teamId ||
            selectedDateForTeamAttendance.value != date)) {
      leavesOfEmp.value = {};
    }
    selectedTeam.value = team ?? selectedTeam.value;
    if (!loadMore) {
      selectedDateForTeamAttendance.value = date ?? DateTime.now();
    }
    final dateString =
        DateTimeFormater.dateTimeFormat(selectedDateForTeamAttendance.value);

    if (loadMore) {
      teamAttendanceLoadMore.value = true;
      pageTeamAttendance += pageTeamAttendance;
    } else {
      teamAttendanceLoading.value = true;
      pageTeamAttendance = 1;
    }
    final result = await attendenceService.getAttendenceList(
        attendenceModel: AttendenceModel(
      employeeIds: [
        selectedTeam.value.teamHead?.employeeId ?? '',
        ...(selectedTeam.value.teamMembers ?? [])
            .map((e) => e.employeeId ?? '')
            .toList()
      ],
      fromDate: dateString,
      toDate: dateString,
      page: pageTeamAttendance,
      pageSize: pageLimit,
    ));

    result.fold(
      (failure) {
        teamAttendanceLoadMore.value = false;
        teamAttendanceLoading.value = false;
        if (!loadMore) {
          myTeamAttendenceList.value = [];
        }
      },
      (success) {
        if (loadMore) {
          myTeamAttendenceList.addAll(success);
          teamAttendanceLoadMore.value = false;
        } else {
          myTeamAttendenceList.value = success;
          teamAttendanceLoading.value = false;
        }
        getLeavesOfEmployesInaDate(
            empId: success.map((e) => e.employeeId ?? '').toList());
      },
    );
  }

  /// get the leaves of the empoloyes with the given [empId]
  Future<void> getLeavesOfEmployesInaDate({required List<String> empId}) async {
    teamLeavesLoadingLoading.value = true;
    print('getLeavesOfEmployesInaDate => 1');
    final date =
        DateTimeFormater.dateTimeFormat(selectedDateForTeamAttendance.value);
    var list = await Get.find<LeaveController>().getAllLeaveInDateRange(
      fromDate: date,
      toDate: date,
      employeeIds: empId,
      limit: empId.length * 2,
    );
    for (var data in list) {
      if (!leavesOfEmp.containsKey(data.employeeId ?? '')) {
        leavesOfEmp[data.employeeId ?? ""] = [];
      }
      leavesOfEmp[data.employeeId]!.add(data);
    }
    teamLeavesLoadingLoading.value = false;
    print('getLeavesOfEmployesInaDate => 2');
  }
}
