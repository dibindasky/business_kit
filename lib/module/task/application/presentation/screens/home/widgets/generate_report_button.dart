import 'package:animate_do/animate_do.dart';
import 'package:bizkit/module/module_manager/application/controller/internet_controller.dart';
import 'package:bizkit/module/task/application/controller/generate_report/generate_report.dart';
import 'package:bizkit/module/task/application/controller/home_controller/home_controller.dart';
import 'package:bizkit/module/task/application/controller/task/task_controller.dart';
import 'package:bizkit/module/task/application/presentation/screens/generate_report/generate_repor.dart';
import 'package:bizkit/utils/constants/colors.dart';
import 'package:bizkit/utils/snackbar/flutter_toast.dart';
import 'package:bizkit/utils/widgets/event_button.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

class GenerateReportButton extends StatelessWidget {
  const GenerateReportButton({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    final internetConnectinController =
        Get.find<InternetConnectionController>();
    final taskGenerateReportController =
        Get.find<TaskGenerateReportController>();
    final taskController = Get.find<CreateTaskController>();
    final homeController = Get.find<TaskHomeScreenController>();
    return Obx(() {
      if ((homeController.progresBarCounts.value.selfToSelf?.all ?? 0) != 0 ||
          (homeController.progresBarCounts.value.othersToSelf?.all ?? 0) != 0 ||
          (homeController.progresBarCounts.value.selfToOthers?.all ?? 0) != 0) {
        return Center(
          child: FadeIn(
            animate: true,
            child: EventButton(
              hieght: 40.h,
              width: 320.w,
              borderRadius: 10,
              text: 'Generate Report',
              textColr: Theme.of(context).colorScheme.onTertiary,
              onTap: () {
                if (internetConnectinController.isConnectedToInternet.value) {
                  taskController.taskSearchController.text = '';
                  taskGenerateReportController.reportCategoryError.value =
                      false;
                  taskGenerateReportController.reportDateError.value = false;
                  taskGenerateReportController.reportPriorityError.value =
                      false;
                  taskGenerateReportController.reportTaskTypeError.value =
                      false;
                  // taskGenerateReportController.toDate.clear();
                  // taskGenerateReportController.fromDate.clear();
                  taskGenerateReportController.selectedRange = null;
                  showModalBottomSheet(
                    context: context,
                    enableDrag: true,
                    isDismissible: true,
                    showDragHandle: true,
                    isScrollControlled: true,
                    backgroundColor: Theme.of(context).scaffoldBackgroundColor,
                    builder: (BuildContext context) {
                      return const ScreenTaskReportGenerator();
                    },
                  );
                } else {
                  showCustomToast(
                    message:
                        'You must be online to generate report. Please check your internet connection.',
                    backgroundColor: kred,
                  );
                }
              },
              color: neonNewLinearGradient,
            ),
          ),
        );
      } else {
        return adjustHieght(60.h);
      }
    });
  }
}
