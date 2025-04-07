// Attendence Module Assets

import 'dart:developer';

import 'package:bizkit/core/routes/routes.dart';
import 'package:get/get.dart';

const String attendenceSolidPdfImg = 'asset/images/fa-solid_file-pdf.png';
const String attendenceMedicalBillImg = 'asset/images/medical_bill_img.png';

// => Onborading Images
const String attendenceOnboardingFirstImg =
    'asset/images/attendence onboarding/attendence_onboard 1.png';
const String attendenceOnboardingSecondImg =
    'asset/images/attendence onboarding/attendence_onboard 2.png';

// => Home Screen
const String attendenceClockBtn =
    'asset/images/attendence module/home screen btns/clockIn_btns.png';
const String attendenceClockInBtn =
    'asset/images/attendence module/home screen btns/clockIn_btn.png';
const String attendenceBreakBtn =
    'asset/images/attendence module/home screen btns/break_btn.png';
const String attendenceLeaveBtn =
    'asset/images/attendence module/home screen btns/leave_btn.png';
const String attendenceClockOutBtn =
    'asset/images/attendence module/home screen btns/clockout_btn.png';
const String exitLottieAnimation = 'asset/module/attendance/exit_lotte.json';
const String sandClockLottieAnimation =
    'asset/module/attendance/sand_clock.json';

// =>  Home screen Dialogs
const String clockInLocationDialogimg =
    'asset/images/attendence module/home screen dialogs/location_img.png';
const String clockInOutsideDialogimg =
    'asset/images/attendence module/home screen dialogs/outside.png';
const String clockInTimeManagementDialogimg =
    'asset/images/attendence module/home screen dialogs/Time management-img.png';
const String clockInSuccessDialogimg =
    'asset/images/attendence module/home screen dialogs/clockIn_success_ig.png';
const String takeBreakDialogimg =
    'asset/images/attendence module/home screen dialogs/coffee_break_img.png';

// => Home screen Clocks

const String clockImg =
    'asset/images/attendence module/home screen clocks/clock.png';
const String afternoonClockImg =
    'asset/images/attendence module/home screen clocks/afternoon.png';
const String countDownClockImg =
    'asset/images/attendence module/home screen clocks/countdown.png';

// Attendence Selection Grid Images
const String timesheetImg =
    'asset/images/attendence module/attendence secetion/timesheet_img.png';
const String teamTimeSheetImg =
    'asset/images/attendence module/attendence secetion/teamtimeSheet_img.png';
const String rulesImg =
    'asset/images/attendence module/attendence secetion/rules_img.png';
const String peltAndPellImg =
    'asset/images/attendence module/attendence secetion/pelt&pell_img.png';
const String leavesImg =
    'asset/images/attendence module/attendence secetion/leaves_img.png';
const String calendarImg =
    'asset/images/attendence module/attendence secetion/calendar_img.png';
const String reportImg =
    'asset/images/attendence module/attendence secetion/report_img.png';

const String swapLeaveImage =
    'asset/images/attendence module/attendence secetion/swap_leave.png';
// => Attendence selection screen- userside

const List<String> imageUrls = [
  timesheetImg,
  leavesImg,
  rulesImg,
  teamTimeSheetImg,
  reportImg,
  calendarImg,
  peltAndPellImg,
];

const List<String> titles = [
  'Timesheet',
  'Leaves',
  'Rules',
  'Team Timesheet',
  'Tickets',
  'Calendar',
  'PELT&PELL',
];

const List<String> peltAndPellWorkModes = [
  'WFH',
  'Hybrid',
  'WFO',
];

List<void Function()> onTaps = [
  () {
    Get.toNamed(Routes.attendenceTimeSheet, id: 2);
  },
  () {
    Get.toNamed(Routes.attendenceLeaves, id: 2);
  },
  () {
    Get.toNamed(Routes.attendenceRules, id: 2);
  },
  () {
    Get.toNamed(Routes.attendenceTeamTimeSheet, id: 2);
  },
  () {
    Get.toNamed(Routes.attendenceReport, id: 2);
  },
  () {
    Get.toNamed(Routes.attendenceCalender, id: 2);
  },
  () {
    Get.toNamed(Routes.attendencePeltAndPell, id: 2);
  },
];

// => Attendence Leaves screen

const List<String> leavesGridTitles = [
  'Leave Balance',
  'Leave Pendings',
  'Leave Approved',
  'Leave Rejected'
];
const List<String> leavesGridSubTitles = ['10', '2', '3', '1'];

// ================ My Team Activities Tab GridView - Management Side ================

const List<String> myTeamActivitiesImageUrls = [
  teamTimeSheetImg,
  calendarImg,
  leavesImg,
  peltAndPellImg,
  reportImg,
];
const List<String> myTeamActivitiesTitles = [
  'Team Timesheet',
  'Calendar',
  'Leaves & Requests',
  'PELT&PELL',
  'Tickets'
];
// ================ My Activities Tab GridView - Management Side ================

const List<String> myActivitiesImageUrls = [
  timesheetImg,
  leavesImg,
  rulesImg,
  reportImg,
  calendarImg,
  peltAndPellImg,
];
const List<String> myActivitiesTitles = [
  'Timesheet',
  'Leaves',
  'Rules',
  'Tickets',
  'Calendar',
  'PELT&PELL',
];
