import 'package:bizkit/module/attendence/application/controller/leave/leave_controller.dart';
import 'package:bizkit/module/attendence/application/controller/report/report_controller.dart';
import 'package:bizkit/module/attendence/domain/model/report/employee_side/department_report_model/department.dart';
import 'package:bizkit/utils/constants/colors.dart';
import 'package:bizkit/utils/constants/constant.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:iconsax/iconsax.dart';

class AttendenceMsLeaveRequestsSearchBar extends StatefulWidget {
  const AttendenceMsLeaveRequestsSearchBar({
    super.key,
    required this.tabController,
  });

  final TabController tabController;

  @override
  State<AttendenceMsLeaveRequestsSearchBar> createState() =>
      _AttendenceMsLeaveRequestsSearchBarState();
}

class _AttendenceMsLeaveRequestsSearchBarState
    extends State<AttendenceMsLeaveRequestsSearchBar>
    with TickerProviderStateMixin {
  bool showDropdown = false; // Toggle between search bar & dropdown

  @override
  Widget build(BuildContext context) {
    final leavesController = Get.find<LeaveController>();

    return Container(
      width: 320.w,
      decoration: BoxDecoration(
        borderRadius: kBorderRadius15,
      ),
      child: Column(
        children: [
          LeaveCustomExpansionTileWidget(
            tabController: widget.tabController,
          ),
          adjustHieght(10.h),
          Obx(
            () => FittedBox(
              fit: BoxFit.scaleDown,
              child: Row(
                children: [
                  ...List.generate(
                    growable: true,
                    4,
                    (index) => Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 5),
                      child: GestureDetector(
                        onTap: () {
                          leavesController.selectTab(index);
                        },
                        child: AnimatedContainer(
                          duration: const Duration(milliseconds: 300),
                          curve: Curves.easeInOut,
                          padding: EdgeInsets.symmetric(horizontal: 10.w),
                          decoration: BoxDecoration(
                            color: leavesController.selectedTabIndex == index
                                ? kneon.withOpacity(0.2)
                                : kGreyNormal.withOpacity(0.2),
                            borderRadius: BorderRadius.circular(20),
                            border: Border.all(color: knill),
                          ),
                          child: Center(
                            child: Padding(
                              padding: const EdgeInsets.all(8.0),
                              child: Text(
                                index == 1
                                    ? 'Pending'
                                    : index == 2
                                        ? 'Approved'
                                        : index == 3
                                            ? 'Rejected'
                                            : 'All',
                                style: Theme.of(context)
                                    .textTheme
                                    .displaySmall
                                    ?.copyWith(
                                        color:
                                            leavesController.selectedTabIndex ==
                                                    index
                                                ? kneon
                                                : kGreyNormal),
                              ),
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
          // adjustHieght(10.h),
        ],
      ),
    );
  }

  /// Search Bar Widget
  Widget _buildSearchBar(LeaveController leavesController) {
    return Padding(
        padding: const EdgeInsets.symmetric(horizontal: 5),
        child: TextField(
          key: const ValueKey(1), // Unique key for AnimatedSwitcher
          controller: leavesController.leaveReqSearchController,
          onTapOutside: (event) => FocusScope.of(context).unfocus(),
          style: Theme.of(context).textTheme.displaySmall,

          decoration: InputDecoration(
            border: InputBorder.none,
            fillColor: knill,
            hintText: 'Search Employee',
            disabledBorder: OutlineInputBorder(
                borderSide: BorderSide(
                  color: kGreyNormal.withOpacity(0.8),
                ),
                borderRadius: kBorderRadius10),
            enabledBorder: OutlineInputBorder(
                borderSide: BorderSide(
                  color: kGreyNormal.withOpacity(0.8),
                ),
                borderRadius: kBorderRadius10),
            focusedBorder: OutlineInputBorder(
                borderSide: const BorderSide(color: kneon),
                borderRadius: kBorderRadius10),
            hintStyle: Theme.of(context)
                .textTheme
                .displaySmall
                ?.copyWith(color: kGreyNormal.withOpacity(0.9)),
            prefixIcon: const Icon(Iconsax.search_status),
            //   suffixIcon: leavesController.leaveReqSearchController.text.isEmpty
            //       ? null
            //       : IconButton(
            //           onPressed: () {
            //             leavesController.leaveReqSearchController.clear();
            //             leavesController.searchLeaveRequests(
            //                 widget.tabController.index, '');
            //             setState(() {
            //               widget.showClose = leavesController
            //                   .leaveReqSearchController.text.isNotEmpty;
            //             });
            //           },
            //           icon: const Icon(Icons.close),
            //         ),
            // ),
            // onChanged: (value) {
            //   leavesController.searchLeaveRequests(
            //       widget.tabController.index, value);
            //   setState(() {
            //     showClose =
            //         leavesController.leaveReqSearchController.text.isNotEmpty;
            //   });
            // },
          ),
        ));
  }

  /// Department Selection Dropdown
  Widget _buildDepartmentDropdown(LeaveController leavesController) {
    final reportController = Get.find<ReportController>();
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 5),
      child: Row(
        children: [
          if (!showDropdown)
            Container(
              width: 270.w,
              key: const ValueKey(2), // Unique key for AnimatedSwitcher
              padding: EdgeInsets.symmetric(horizontal: 10.w),
              decoration: BoxDecoration(
                color: kneon.withOpacity(0.1),
                borderRadius: kBorderRadius10,
              ),
              child: Obx(() => DropdownButtonHideUnderline(
                    child: DropdownButton<Department>(
                      isExpanded: true,
                      hint: Text(
                        leavesController.selectedDepartment.value.department ??
                            "Select Department",
                        style: Theme.of(context)
                            .textTheme
                            .displaySmall
                            ?.copyWith(
                                color: leavesController.selectedDepartment.value
                                            .department ==
                                        null
                                    ? kneon
                                    : kneon),
                      ),
                      iconEnabledColor: kneon,
                      elevation: 1,
                      items: reportController.departmentReport.value.departments
                              ?.map<DropdownMenuItem<Department>>(
                                  (Department dept) {
                            return DropdownMenuItem<Department>(
                              value: dept,
                              child: Text(
                                overflow: TextOverflow.ellipsis,
                                dept.department ?? '',
                                style: Theme.of(context).textTheme.displaySmall,
                              ),
                            );
                          }).toList() ??
                          [],
                      onChanged: (Department? value) {
                        if (value != null) {
                          leavesController.selectedDepartment.value = value;
                          if (leavesController.upcomingOrPast.value) {
                            leavesController.getUpcomingLeaveRequests();
                          } else {
                            leavesController.getPastLeaveRequests();
                          }
                        }
                      },
                    ),
                  )),
            ),
        ],
      ),
    );
  }
}

class LeaveCustomExpansionTileWidget extends StatefulWidget {
  const LeaveCustomExpansionTileWidget({
    super.key,
    required this.tabController,
  });

  final TabController tabController;

  @override
  State<LeaveCustomExpansionTileWidget> createState() =>
      _LeaveCustomExpansionTileWidgetState();
}

class _LeaveCustomExpansionTileWidgetState
    extends State<LeaveCustomExpansionTileWidget>
    with SingleTickerProviderStateMixin {
  bool isExpanded = false;
  bool showClose = false;

  @override
  Widget build(BuildContext context) {
    final LeaveController leavesController = Get.find<LeaveController>();
    final ReportController reportController = Get.find<ReportController>();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Expanded(
              child: Container(
                padding: EdgeInsets.symmetric(horizontal: 10.w),
                decoration: BoxDecoration(
                  color: kneon.withOpacity(0.1),
                  borderRadius: kBorderRadius10,
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Expanded(
                      child: Obx(() => DropdownButtonHideUnderline(
                            child: DropdownButton<Department>(
                              focusColor: knill,
                              isExpanded: true,
                              elevation: 1,
                              hint: Text(
                                leavesController
                                        .selectedDepartment.value.department ??
                                    "Select Department",
                                style: Theme.of(context)
                                    .textTheme
                                    .displaySmall
                                    ?.copyWith(
                                        color: leavesController
                                                    .selectedDepartment
                                                    .value
                                                    .department ==
                                                null
                                            ? kneon
                                            : kneon),
                              ),
                              icon:
                                  reportController.departmentReportLoading.value
                                      ? const SizedBox(
                                          height: 20,
                                          width: 20,
                                          child: CircularProgressIndicator(
                                            strokeWidth: 2,
                                            color: kneon,
                                          ),
                                        )
                                      : leavesController.selectedDepartment
                                                  .value.department ==
                                              null
                                          ? const Icon(
                                              Icons.arrow_drop_down,
                                              color: kneon,
                                              size: 30,
                                            )
                                          : const Icon(Icons.abc, color: knill),
                              items: reportController
                                      .departmentReport.value.departments
                                      ?.map<DropdownMenuItem<Department>>(
                                          (Department dept) {
                                    return DropdownMenuItem<Department>(
                                      value: dept,
                                      child: Text(
                                        dept.department ?? '',
                                        style: Theme.of(context)
                                            .textTheme
                                            .displaySmall,
                                      ),
                                    );
                                  }).toList() ??
                                  [],
                              autofocus: true,
                              onChanged: (Department? value) {
                                if (value != null) {
                                  leavesController.selectedDepartment.value =
                                      value;
                                  if (leavesController.upcomingOrPast.value) {
                                    leavesController.showDropdown.value = true;
                                    leavesController.getUpcomingLeaveRequests();
                                  } else {
                                    leavesController.showDropdown.value = true;
                                    leavesController.getPastLeaveRequests();
                                  }
                                }
                              },
                            ),
                          )),
                    ),
                    Obx(
                      () {
                        if (leavesController
                                .selectedDepartment.value.department !=
                            null) {
                          return GestureDetector(
                            onTap: () {
                              leavesController.showDropdown.value = false;
                              leavesController.selectedDepartment.value =
                                  Department();
                              if (leavesController.upcomingOrPast.value) {
                                leavesController.showDropdown.value = true;
                                leavesController.getUpcomingLeaveRequests();
                              } else {
                                leavesController.showDropdown.value = true;
                                leavesController.getPastLeaveRequests();
                              }
                            },
                            child: const Icon(Iconsax.close_circle,
                                size: 20, color: kneon),
                          );
                        } else {
                          return kempty;
                        }
                      },
                    )
                  ],
                ),
              ),
            ),
            adjustWidth(10),
            GestureDetector(
              onTap: () {
                setState(() {
                  isExpanded = !isExpanded;
                });
              },
              child: Container(
                width: 45.w,
                height: 40.h,
                decoration: BoxDecoration(
                  borderRadius: kBorderRadius10,
                  color: kneon.withOpacity(0.1),
                ),
                child: Padding(
                  padding: const EdgeInsets.all(10),
                  child: Center(
                    child: AnimatedSwitcher(
                      duration: const Duration(milliseconds: 300),
                      transitionBuilder:
                          (Widget child, Animation<double> anim) {
                        return ScaleTransition(scale: anim, child: child);
                      },
                      child: Icon(
                        isExpanded ? Icons.search_off : Icons.search,
                        size: 20,
                        color: kneon,
                        key: ValueKey<bool>(isExpanded),
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
        AnimatedSize(
          duration: const Duration(milliseconds: 300),
          curve: Curves.linear,
          child: isExpanded
              ? Padding(
                  padding: const EdgeInsets.symmetric(vertical: 5),
                  child: TextField(
                    style: Theme.of(context).textTheme.displaySmall,
                    onTapOutside: (event) => FocusScope.of(context).unfocus(),
                    controller: leavesController.leaveReqSearchController,
                    decoration: InputDecoration(
                      border: InputBorder.none,
                      fillColor: knill,
                      hintText:
                          'Search by Employee Name, Phone Number, or Email',
                      alignLabelWithHint: true,
                      disabledBorder: OutlineInputBorder(
                          borderSide: const BorderSide(
                            color: knill,
                          ),
                          borderRadius: kBorderRadius10),
                      enabledBorder: OutlineInputBorder(
                          borderSide: const BorderSide(
                            color: kGrayLight,
                          ),
                          borderRadius: kBorderRadius10),
                      focusedBorder: OutlineInputBorder(
                          borderSide: const BorderSide(color: kneon),
                          borderRadius: kBorderRadius10),
                      hintStyle: Theme.of(context)
                          .textTheme
                          .displaySmall
                          ?.copyWith(
                              color: kGreyNormal.withOpacity(0.9),
                              fontSize: 10.sp),
                      prefixIcon: const Icon(
                        Icons.search,
                        color: kneon,
                      ),
                      suffixIcon:
                          leavesController.leaveReqSearchController.text.isEmpty
                              ? null
                              : IconButton(
                                  onPressed: () {
                                    leavesController.leaveReqSearchController
                                        .clear();
                                    leavesController.searchLeaveRequests(
                                        widget.tabController.index, '');
                                    setState(() {
                                      showClose = leavesController
                                          .leaveReqSearchController
                                          .text
                                          .isNotEmpty;
                                    });
                                  },
                                  icon: const Icon(
                                    Iconsax.close_circle,
                                    size: 20,
                                    color: kneon,
                                  ),
                                ),
                    ),
                    onChanged: (value) {
                      leavesController.searchLeaveRequests(
                          widget.tabController.index, value);
                      setState(() {
                        showClose = leavesController
                            .leaveReqSearchController.text.isNotEmpty;
                      });
                    },
                  ),
                )
              : const SizedBox.shrink(),
        ),
      ],
    );
  }
}
