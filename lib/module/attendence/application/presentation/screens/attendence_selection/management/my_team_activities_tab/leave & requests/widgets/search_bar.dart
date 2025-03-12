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
    extends State<AttendenceMsLeaveRequestsSearchBar> {
  bool showClose = false;
  bool showDropdown = false; // Toggle between search bar & dropdown

  @override
  Widget build(BuildContext context) {
    final leavesController = Get.find<LeaveController>();

    return Obx(
      () => Container(
        width: 320.w,
        decoration: BoxDecoration(
          borderRadius: kBorderRadius15,
        ),
        child: Row(
          children: [
            Expanded(
              child: AnimatedSwitcher(
                duration: const Duration(milliseconds: 300),
                child: leavesController.showDropdown.value
                    ? _buildDepartmentDropdown(leavesController)
                    : _buildSearchBar(leavesController),
              ),
            ),
            adjustWidth(5.w),
            GestureDetector(
              onTap: () {
                leavesController.showDropdown.value =
                    !leavesController.showDropdown.value;
                leavesController.selectedDepartment.value = Department();
              },
              child: Container(
                width: 45.w,
                height: 45.h,
                decoration: BoxDecoration(
                    borderRadius: kBorderRadius10,
                    border: Border.all(
                      color: kGreyNormal.withOpacity(0.8),
                    ),
                    color: knill),
                child: Padding(
                  padding: const EdgeInsets.all(10),
                  child: Center(
                    child: Icon(
                      leavesController.showDropdown.value
                          ? Iconsax.search_status
                          : Iconsax.sort,
                      size: 20,
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  /// Search Bar Widget
  Widget _buildSearchBar(LeaveController leavesController) {
    return TextField(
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
        suffixIcon: leavesController.leaveReqSearchController.text.isEmpty
            ? const Icon(Iconsax.search_status)
            : IconButton(
                onPressed: () {
                  leavesController.leaveReqSearchController.clear();
                  leavesController.searchLeaveRequests(
                      widget.tabController.index, '');
                  setState(() {
                    showClose = leavesController
                        .leaveReqSearchController.text.isNotEmpty;
                  });
                },
                icon: const Icon(Icons.close),
              ),
      ),
      onChanged: (value) {
        leavesController.searchLeaveRequests(widget.tabController.index, value);
        setState(() {
          showClose = leavesController.leaveReqSearchController.text.isNotEmpty;
        });
      },
    );
  }

  /// Department Selection Dropdown
  Widget _buildDepartmentDropdown(LeaveController leavesController) {
    final reportController = Get.find<ReportController>();
    return Container(
      key: const ValueKey(2), // Unique key for AnimatedSwitcher
      padding: EdgeInsets.symmetric(horizontal: 10.w),
      decoration: BoxDecoration(
        borderRadius: kBorderRadius10,
        border: Border.all(color: kGreyNormal.withOpacity(0.8)),
      ),
      child: Obx(() => DropdownButtonHideUnderline(
            child: DropdownButton<Department>(
              isExpanded: true,
              hint: Text(
                leavesController.selectedDepartment.value.department ??
                    "Select Department",
                style: Theme.of(context).textTheme.displaySmall?.copyWith(
                    color:
                        leavesController.selectedDepartment.value.department ==
                                null
                            ? kGreyNormal.withOpacity(0.9)
                            : kblack),
              ),
              iconEnabledColor: kblack,
              elevation: 1,
              items: reportController.departmentReport.value.departments
                      ?.map<DropdownMenuItem<Department>>((Department dept) {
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
    );
  }
}
