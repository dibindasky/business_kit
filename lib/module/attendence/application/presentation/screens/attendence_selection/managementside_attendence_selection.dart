import 'package:bizkit/module/attendence/application/presentation/screens/attendence_selection/management/widgets/grid_view_section.dart';
import 'package:bizkit/module/attendence/application/presentation/screens/attendence_selection/management/widgets/tabs_section.dart';
import 'package:bizkit/module/module_manager/application/controller/access/access_controller.dart';
import 'package:bizkit/utils/constants/colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import '../../widgets/attendence_appbar.dart';

class AttendenceSelectionManagementSide extends StatefulWidget {
  const AttendenceSelectionManagementSide({super.key});

  @override
  _AttendenceSelectionManagementSideState createState() =>
      _AttendenceSelectionManagementSideState();
}

class _AttendenceSelectionManagementSideState
    extends State<AttendenceSelectionManagementSide>
    with TickerProviderStateMixin {
  @override
  Widget build(BuildContext context) {
    final accessController = Get.find<AccessController>();
    TabController tabController = TabController(
      length: accessController.showAttendaceManagementTab.value ? 2 : 1,
      vsync: this,
    );
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 15.0, vertical: 0),
          child: Obx(() => Column(
                children: [
                  adjustHieght(10.h),
                  const AttendenceAppBar(),
                  adjustHieght(15.h),
                  // if user have access to management side.. then only show the tab
                  // if (accessController.showAttendaceManagementTab.value)
                  //   TabsSection(tabController: tabController),
                  adjustHieght(15.h),
                  if (!accessController.accessCheckingLoading.value)
                    GridViewSection(tabController: tabController)
                ],
              )),
        ),
      ),
    );
  }
}
