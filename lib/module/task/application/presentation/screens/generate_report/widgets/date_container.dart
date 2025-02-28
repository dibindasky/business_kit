import 'package:bizkit/module/task/application/controller/generate_report/generate_report.dart';
import 'package:bizkit/utils/constants/colors.dart';
import 'package:bizkit/utils/constants/constant.dart';
import 'package:bizkit/utils/intl/intl_date_formater.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:go_router/go_router.dart';
import 'package:iconsax/iconsax.dart';
import 'package:syncfusion_flutter_datepicker/datepicker.dart';

class DateContainer extends StatelessWidget {
  DateContainer({super.key, this.title, this.isFromDate, this.borderColor});
  final Color? borderColor;
  final String? title;
  final bool? isFromDate;

  final controllerr = Get.find<TaskGenerateReportController>();

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        adjustHieght(8.h),
        GetBuilder<TaskGenerateReportController>(
          builder: (controller) => Row(
            children: [
              InkWell(
                onTap: () {
                  showModalBottomSheet(
                    backgroundColor: Theme.of(context).scaffoldBackgroundColor,
                    context: context,
                    enableDrag: true,
                    isDismissible: true,
                    showDragHandle: true,
                    isScrollControlled: true,
                    builder: (BuildContext context) {
                      // Parse dates from controller (if available)
                      DateTime? fromDate;
                      DateTime? toDate;

                      if (controller.fromDate.value.isNotEmpty &&
                          controller.toDate.value.isNotEmpty) {
                        fromDate = DateTime.tryParse(controller.fromDate.value);
                        toDate = DateTime.tryParse(controller.toDate.value);
                      }
                      return SizedBox(
                        width: double.infinity,
                        height: khieght * 0.5,
                        child: SfDateRangePicker(
                            backgroundColor:
                                Theme.of(context).scaffoldBackgroundColor,
                            onCancel: () {
                              controllerr.selectedRange = null;
                              controller.fromDate.value = '';
                              controller.toDate.value = '';
                              GoRouter.of(context).pop(context);
                            },
                            // cancelText: 'Cancel',
                            // confirmText: 'Ok',
                            onSubmit: (p0) {
                              GoRouter.of(context).pop(context);
                              // controllerr.selectedRange = null;
                            },
                            showActionButtons: true,
                            toggleDaySelection: true,
                            extendableRangeSelectionDirection:
                                ExtendableRangeSelectionDirection.forward,
                            selectionMode: DateRangePickerSelectionMode.range,
                            headerHeight: 30.h,

                            /// Pass the dynamically selected range
                            initialSelectedRanges:
                                (fromDate != null && toDate != null)
                                    ? [PickerDateRange(fromDate, toDate)]
                                    : [],
                            showNavigationArrow: true,
                            headerStyle: DateRangePickerHeaderStyle(
                              textAlign: TextAlign.center,
                              backgroundColor:
                                  Theme.of(context).scaffoldBackgroundColor,
                            ),
                            onSelectionChanged:
                                (DateRangePickerSelectionChangedArgs args) {
                              if (args.value is PickerDateRange) {
                                PickerDateRange range = args.value;
                                final DateTime startDate =
                                    range.startDate ?? DateTime.now();
                                final DateTime endDate =
                                    range.endDate ?? DateTime.now();
                                controllerr.changeFromDate(
                                    DateTimeFormater.dateTimeFormat(startDate));
                                controllerr.changeToDate(
                                    DateTimeFormater.dateTimeFormat(endDate));
                                controllerr.reportDateError.value = false;
                                controllerr.selectedRange = range;
                              }
                            },
                            allowViewNavigation: true,
                            initialSelectedRange: controllerr.selectedRange),
                      );
                    },
                  );
                },
                child: Card(
                  elevation: 0,
                  child: Container(
                    width: kwidth * .88,
                    padding: const EdgeInsets.symmetric(
                        horizontal: 12, vertical: 16),
                    decoration: BoxDecoration(
                        color: knill,
                        borderRadius: kBorderRadius10,
                        border: Border.all(
                            color: borderColor != null
                                ? borderColor!
                                : kGreyNormal,
                            width: 1)),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Expanded(
                          child: Obx(() => Text(
                                controllerr.fromDate.value != '' &&
                                        controllerr.toDate.value != ''
                                    ? '${controllerr.fromDate.value}  to  ${controllerr.toDate.value}'
                                    : title ?? 'Select Date Range',
                                style: Theme.of(context).textTheme.displaySmall,
                              )),
                        ),
                        const Icon(Iconsax.calendar_1, color: kneon),
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
