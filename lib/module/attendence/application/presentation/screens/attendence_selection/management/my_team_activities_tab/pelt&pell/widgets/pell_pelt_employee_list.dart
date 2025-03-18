import 'package:animate_do/animate_do.dart';
import 'package:bizkit/core/routes/routes.dart';
import 'package:bizkit/module/attendence/application/controller/pelt_and_pell/pelt_and_pell_controller.dart';
import 'package:bizkit/module/attendence/application/presentation/screens/attendence_selection/management/my_team_activities_tab/team_timesheet/widgets/employee_timesheet_container.dart';
import 'package:bizkit/utils/constants/colors.dart';
import 'package:bizkit/utils/constants/constant.dart';
import 'package:bizkit/utils/shimmer/shimmer.dart';
import 'package:bizkit/utils/widgets/popup_button.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:go_router/go_router.dart';

class PellAndPeltMsEmployeeList extends StatelessWidget {
  const PellAndPeltMsEmployeeList({super.key});

  @override
  Widget build(BuildContext context) {
    final pellAndPeltController = Get.find<PeltAndPellController>();
    return SafeArea(
      child: Scaffold(
        body: Column(
          children: [
            const PopupBackButton(
              title: 'Employee List',
            ),
            Expanded(
              child: SingleChildScrollView(
                child: Padding(
                  padding: const EdgeInsets.symmetric(
                      horizontal: 1.0, vertical: 8.0),
                  child: Column(
                    children: [
                      Obx(() => pellAndPeltController.employeeListLoading.value
                          ? Padding(
                              padding:
                                  const EdgeInsets.only(left: 15, right: 15),
                              child: ShimmerLoader(
                                itemCount: 5,
                                height: 70,
                                width: double.infinity,
                                seprator: kHeight10,
                              ),
                            )
                          : ListView.separated(
                              physics: const NeverScrollableScrollPhysics(),
                              separatorBuilder: (context, index) =>
                                  const SizedBox(height: 1),
                              itemCount: pellAndPeltController
                                  .attendanceEmployeeList.length,
                              shrinkWrap: true,
                              itemBuilder: (context, index) {
                                final employeeList = pellAndPeltController
                                    .attendanceEmployeeList[index];

                                return GestureDetector(
                                  onTap: () {
                                    GoRouter.of(context).pushNamed(Routes
                                        .attendancePellAndPeltMsUserDetials);
                                    if (pellAndPeltController
                                        .msPellAndPeltPendingList.isEmpty) {
                                      pellAndPeltController
                                          .fetchMsPendingPellAndPeltReq(
                                              'pending',
                                              employeeId:
                                                  employeeList.employeeId);
                                    }
                                    if (pellAndPeltController
                                        .msPellAndPeltavailbleList.isEmpty) {
                                      pellAndPeltController
                                          .fetchMsAvailblePellAndPeltReq(
                                              'accepted',
                                              employeeId:
                                                  employeeList.employeeId);
                                    }
                                    pellAndPeltController
                                        .msUserDetailfromEmployeeList
                                        .value = employeeList;
                                  },
                                  child: FadeInRight(
                                    animate: true,
                                    child: Hero(
                                      tag: employeeList.employeeId ?? '',
                                      child: Padding(
                                        padding: const EdgeInsets.only(
                                            left: 15, right: 15),
                                        child: EmployeeTimeSheetContainer(
                                          employeProfile:
                                              employeeList.profilePicture ?? '',
                                          attendence: employeeList.status ?? '',
                                          employeDesignation:
                                              employeeList.email ?? '',
                                          employeName: employeeList.name ?? '',
                                          attendenceColor:
                                              employeeList.status == 'present'
                                                  ? kgreen
                                                  : klightred,
                                        ),
                                      ),
                                    ),
                                  ),
                                );
                              },
                            )),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
