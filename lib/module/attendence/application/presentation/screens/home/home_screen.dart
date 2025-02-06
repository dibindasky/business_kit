import 'package:bizkit/module/attendence/application/controller/attendence/attendence_controller.dart';
import 'package:bizkit/module/attendence/application/controller/pelt_and_pell/pelt_and_pell_controller.dart';
import 'package:bizkit/module/attendence/application/presentation/screens/home/widgets/clock_time/clock_time_screen.dart';
import 'package:bizkit/module/attendence/application/presentation/widgets/attendence_activity_daily_list.dart';
import 'package:bizkit/module/attendence/application/presentation/widgets/attendence_appbar.dart';
import 'package:bizkit/utils/constants/colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import 'widgets/home_middle_section.dart';

class AttendenceHomeScreen extends StatelessWidget {
  const AttendenceHomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: RefreshIndicator(
          onRefresh: () async {
            await Get.find<PeltAndPellController>().fetchPeltAndPellDetails();
            await Get.find<AttendenceController>()
                .fetchTodaysAttendanceHistory();
          },
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 15.0, vertical: 0),
            child: ListView(
              children: [
                const AttendenceAppBar(),
                adjustHieght(18.h),
                // IconButton(onPressed: (){
                //   Navigator.of(context).push(MaterialPageRoute(builder: (context)=>ClockTimeDynamic())); 
                // }, icon: Icon(Icons.abc)),
                const AttendenceHomeMiddleSection(),
                adjustHieght(29.h),
                const ActivityListDayWise()
              ],
            ),
          ),
        ),
      ),
    );
  }
}
