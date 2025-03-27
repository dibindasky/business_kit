import 'package:bizkit/core/routes/routes.dart';
import 'package:bizkit/module/attendence/application/controller/leave/leave_controller.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:go_router/go_router.dart';
import 'package:iconsax/iconsax.dart';
import 'package:syncfusion_flutter_datepicker/datepicker.dart';

import '../../../../../../../../../utils/constants/colors.dart';
import '../../../../../../../../../utils/snackbar/flutter_toast.dart';
import '../../../../../../../../module_manager/application/controller/internet_controller.dart';

class AttendenceLeavesAppbar extends StatelessWidget {
  const AttendenceLeavesAppbar({super.key});

  @override
  Widget build(BuildContext context) {
    final internetConnectinController =
        Get.find<InternetConnectionController>();
    final LeaveController leaveController = Get.find<LeaveController>();
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 17, vertical: 8),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            children: [
              GestureDetector(
                onTap: () {
                  GoRouter.of(context).pop(context);
                },
                child: CircleAvatar(
                  backgroundColor: Theme.of(context).colorScheme.onPrimary,
                  child: Icon(
                    Icons.arrow_back_ios_new,
                    size: 19.sp,
                    color: Theme.of(context).colorScheme.onTertiary,
                  ),
                ),
              ),
              adjustWidth(20.w),
              Text(
                'Leaves',
                style: Theme.of(context).textTheme.displayMedium,
              )
            ],
          ),
          GestureDetector(
            onTap: () {
              if (internetConnectinController.isConnectedToInternet.value) {
                leaveController.selectedFiles.clear();
                leaveController.leaveReasonController.clear();
                leaveController.selectedDates.clear();
                leaveController.selectedRange.value =
                    PickerDateRange(DateTime.now(), DateTime.now());
                leaveController.fromDate.value = '';
                leaveController.toDate.value = '';
                leaveController.leaveTypeError.value = false;
                leaveController.leaveDateError.value = false;
                leaveController.isDateRangeEnabled.value = false;
                leaveController.alredyAppliedDatesError.value = [];
                GoRouter.of(context).pushNamed(Routes.attendenceAddNewLeave);
              } else {
                showCustomToast(
                  message:
                      'You must be online to apply a leave. Please check your internet connection.',
                  backgroundColor: kred,
                );
              }
            },
            child: Container(
              width: 45.w,
              height: 45.h,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(color: klightgrey),
                color: Theme.of(context).colorScheme.onTertiary,
              ),
              child: Center(
                child: Icon(
                  Iconsax.add,
                  color: Theme.of(context).primaryColor,
                  size: 20,
                ),
              ),
            ),
          )
        ],
      ),
    );
  }
}
