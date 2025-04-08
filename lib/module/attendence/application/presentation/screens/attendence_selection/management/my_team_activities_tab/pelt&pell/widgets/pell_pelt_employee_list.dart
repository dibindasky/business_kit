import 'package:animate_do/animate_do.dart';
import 'package:bizkit/core/routes/routes.dart';
import 'package:bizkit/module/attendence/application/controller/pelt_and_pell/pelt_and_pell_controller.dart';
import 'package:bizkit/module/attendence/application/presentation/screens/attendence_selection/management/my_team_activities_tab/team_timesheet/widgets/employee_timesheet_container.dart';
import 'package:bizkit/utils/constants/colors.dart';
import 'package:bizkit/utils/constants/constant.dart';
import 'package:bizkit/utils/refresh_indicator/refresh_custom.dart';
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
        body: RefreshIndicator(
          onRefresh: () async {
            pellAndPeltController.getAttendanceemployeeList();
          },
          child: Column(
            children: [
              const PopupBackButton(
                title: 'Employee List',
              ),
              Expanded(
                child: SingleChildScrollView(
                  physics: const AlwaysScrollableScrollPhysics(),
                  controller: pellAndPeltController.scrollController,
                  child: Padding(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 1.0, vertical: 8.0),
                    child: Obx(() => pellAndPeltController
                            .employeeListLoading.value
                        ? Padding(
                            padding: const EdgeInsets.only(left: 15, right: 15),
                            child: ShimmerLoader(
                              itemCount: 5,
                              height: 70,
                              width: double.infinity,
                              seprator: kHeight10,
                            ),
                          )
                        : pellAndPeltController.attendanceEmployeeList.isEmpty
                            ? ErrorRefreshIndicator(
                                shrinkWrap: true,
                                onRefresh: () {
                                  pellAndPeltController
                                          .employeeListErrorCheck.value
                                      ? pellAndPeltController
                                          .getAttendanceemployeeList()
                                      : pellAndPeltController
                                          .getAttendanceemployeeList();
                                },
                                errorMessage: pellAndPeltController
                                        .employeeListErrorCheck.value
                                    ? 'Try Again'
                                    : 'There is No Employee list',
                                image: emptyNodata2,
                              )
                            : ListView.separated(
                                physics: const NeverScrollableScrollPhysics(),
                                separatorBuilder: (context, index) =>
                                    const SizedBox(height: 1),
                                itemCount: pellAndPeltController
                                        .attendanceEmployeeList.length +
                                    (pellAndPeltController
                                            .employeeListPaginationLoading.value
                                        ? 1
                                        : 0),
                                shrinkWrap: true,
                                itemBuilder: (context, index) {
                                  // final employeeList = pellAndPeltController
                                  //     .attendanceEmployeeList[index];

                                  if (index >=
                                      pellAndPeltController
                                          .attendanceEmployeeList.length) {
                                    return Padding(
                                      padding: const EdgeInsets.only(
                                          left: 15, right: 15),
                                      child: ShimmerLoader(
                                        itemCount: 1,
                                        height: 70,
                                        width: double.infinity,
                                        seprator: kHeight10,
                                      ),
                                    );
                                  }

                                  return GestureDetector(
                                    onTap: () {
                                      GoRouter.of(context).pushNamed(Routes
                                          .attendancePellAndPeltMsUserDetials);

                                      pellAndPeltController
                                          .fetchMsPendingPellAndPeltReq(
                                              'pending',
                                              employeeId: pellAndPeltController
                                                  .attendanceEmployeeList[index]
                                                  .employeeId);

                                      pellAndPeltController
                                          .fetchMsAvailblePellAndPeltReq(
                                              employeeId: pellAndPeltController
                                                  .attendanceEmployeeList[index]
                                                  .employeeId);
                                      pellAndPeltController
                                              .msUserDetailfromEmployeeList
                                              .value =
                                          pellAndPeltController
                                              .attendanceEmployeeList[index];
                                    },
                                    child: FadeInRight(
                                      animate: true,
                                      child: Hero(
                                        tag: pellAndPeltController
                                                .attendanceEmployeeList[index]
                                                .employeeId ??
                                            '',
                                        child: Padding(
                                          padding: const EdgeInsets.only(
                                              left: 15, right: 15),
                                          child: EmployeeTimeSheetContainer(
                                            employeProfile:
                                                pellAndPeltController
                                                        .attendanceEmployeeList[
                                                            index]
                                                        .profilePicture ??
                                                    '',
                                            attendence: pellAndPeltController
                                                    .attendanceEmployeeList[
                                                        index]
                                                    .status ??
                                                '',
                                            employeDesignation:
                                                pellAndPeltController
                                                        .attendanceEmployeeList[
                                                            index]
                                                        .email ??
                                                    '',
                                            employeName: pellAndPeltController
                                                    .attendanceEmployeeList[
                                                        index]
                                                    .name ??
                                                '',
                                            attendenceColor: pellAndPeltController
                                                        .attendanceEmployeeList[
                                                            index]
                                                        .status ==
                                                    'present'
                                                ? kgreen
                                                : klightred,
                                          ),
                                        ),
                                      ),
                                    ),
                                  );
                                },
                              )),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
