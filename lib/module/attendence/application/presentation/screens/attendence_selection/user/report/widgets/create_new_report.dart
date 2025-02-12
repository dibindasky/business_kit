// ignore_for_file: must_be_immutable

import 'package:bizkit/module/attendence/application/controller/report/report_controller.dart';
import 'package:bizkit/module/attendence/application/presentation/screens/attendence_selection/user/report/widgets/report_success_dialog.dart';
import 'package:bizkit/utils/constants/colors.dart';
import 'package:bizkit/utils/constants/constant.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:go_router/go_router.dart';

import '../../../../../../../../../utils/widgets/event_button.dart';

class AttendenceCreateNewReportScreen extends StatefulWidget {
  const AttendenceCreateNewReportScreen({super.key});

  @override
  State<AttendenceCreateNewReportScreen> createState() =>
      _AttendenceCreateNewReportScreenState();
}

class _AttendenceCreateNewReportScreenState
    extends State<AttendenceCreateNewReportScreen> {
  String? reportType;
  String? departmentType;
  final reportController=Get.find<ReportController>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 14.0, vertical: 5),
            child: Column(
              children: [
                Row(
                  children: [
                    GestureDetector(
                      onTap: () {
                        GoRouter.of(context).pop(context);
                      },
                      child: CircleAvatar(
                        backgroundColor:
                            Theme.of(context).colorScheme.onPrimary,
                        child: Icon(
                          Icons.arrow_back_ios_new,
                          size: 18.sp,
                          color: Theme.of(context).colorScheme.onTertiary,
                        ),
                      ),
                    ),
                    adjustWidth(20.w),
                    Text(
                      'New Report',
                      style: Theme.of(context).textTheme.displayMedium,
                    ),
                  ],
                ),
                adjustHieght(25.h),
                Card(
                  elevation: 0,
                  child: Container(
                    width: 320.w,
                    height: 45.h,
                    decoration: BoxDecoration(
                      borderRadius: kBorderRadius5,
                    ),
                    child: DropdownButtonHideUnderline(
                      child: DropdownButton<String>(
                        isExpanded: true,
                        icon: const Padding(
                          padding: EdgeInsets.symmetric(horizontal: 15),
                          child: Icon(Icons.keyboard_arrow_down_rounded),
                        ),
                        hint: Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 17),
                          child: Text(
                            reportType ?? 'Report About',
                            style: Theme.of(context).textTheme.displaySmall,
                          ),
                        ),
                        items: <String>[
                          'ClockIn Not Working',
                          'Network problem',
                          'Server downtime',
                          'Leave Request Issue',
                          'System outage',
                        ].map<DropdownMenuItem<String>>((String value) {
                          return DropdownMenuItem<String>(
                            value: value,
                            child: Text(
                              value,
                              style: Theme.of(context).textTheme.displaySmall,
                            ),
                          );
                        }).toList(),
                        onChanged: (String? value) {
                          setState(() {
                            reportType = value;
                          });
                        },
                      ),
                    ),
                  ),
                ),
                adjustHieght(15.h),
                Card(
                  elevation: 0,
                  child: Container(
                    width: 320.w,
                    height: 45.h,
                    decoration: BoxDecoration(
                      borderRadius: kBorderRadius5,
                    ),
                    child: DropdownButtonHideUnderline(
                      child: DropdownButton<String>(
                        isExpanded: true,
                        icon: const Padding(
                          padding: EdgeInsets.symmetric(horizontal: 15),
                          child: Icon(Icons.keyboard_arrow_down_rounded),
                        ),
                        hint: Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 17),
                          child: Text(
                            departmentType ?? 'Department',
                            style: Theme.of(context).textTheme.displaySmall,
                          ),
                        ),
                        items: <String>[
                          'Hr',
                          'Development',
                          'Test',
                          'Other',
                        ].map<DropdownMenuItem<String>>((String value) {
                          return DropdownMenuItem<String>(
                            value: value,
                            child: Text(
                              value,
                              style: Theme.of(context).textTheme.displaySmall,
                            ),
                          );
                        }).toList(),
                        onChanged: (String? value) {
                          setState(() {
                            departmentType = value;
                          });
                        },
                      ),
                    ),
                  ),
                ),
                adjustHieght(15.h),
                Card(
                  elevation: 0,
                  child: Container(
                    width: 320.w,
                    height: 170.h,
                    decoration: BoxDecoration(
                      borderRadius: kBorderRadius5,
                    ),
                    child: TextField(
                      onTapOutside: (event) => FocusScope.of(context).unfocus(),
                      expands: true,
                      maxLines: null,
                      minLines: null,
                      style: Theme.of(context).textTheme.displaySmall,
                      decoration: InputDecoration(
                        border: InputBorder.none,
                        fillColor: knill,
                        hintText: 'Write here',
                        enabledBorder: InputBorder.none,
                        focusedBorder: InputBorder.none,
                        hintStyle: Theme.of(context).textTheme.displaySmall,
                      ),
                    ),
                  ),
                ),
                adjustHieght(15.h),
                Card(
                  elevation: 0,
                  child: Container(
                    width: 320.w,
                    height: 40.h,
                    decoration: BoxDecoration(
                      borderRadius: kBorderRadius5,
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Padding(
                          padding: const EdgeInsets.only(left: 17),
                          child: Text(
                            'Upload file',
                            style: Theme.of(context).textTheme.displaySmall,
                          ),
                        ),
                        Container(
                          decoration: const BoxDecoration(
                            color: kblack,
                            borderRadius: BorderRadius.only(
                              topRight: Radius.circular(5),
                              bottomRight: Radius.circular(5),
                            ),
                          ),
                          width: 105.w,
                          height: 50.h,
                          child: Center(
                            child: Text(
                              'Browse',
                              style: Theme.of(context).textTheme.bodySmall,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                adjustHieght(50.h),
                EventButton(
                  width: kwidth * 0.6,
                  color: neonNewLinearGradient,
                  text: 'Submit',
                  textColr: kwhite,
                  onTap: () {
                    showReportSuccessDialog(context: context);
                  },
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
