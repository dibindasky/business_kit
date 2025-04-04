// import 'package:bizkit/module/attendence/application/controller/report/report_controller.dart';
// import 'package:bizkit/utils/animations/expansion_tile.dart';
// import 'package:bizkit/utils/constants/colors.dart';
// import 'package:flutter/material.dart';
// import 'package:flutter_screenutil/flutter_screenutil.dart';
// import 'package:get/get.dart';
// import 'package:go_router/go_router.dart';
// import 'package:iconsax/iconsax.dart';

// import '../../../../../../../../../../utils/animations/custom_expansion_view_more_less_buttons.dart';

// class AttendenceMsLeavesAppbar extends StatelessWidget {
//   final String title;
//   const AttendenceMsLeavesAppbar({super.key, required this.title});

//   void _showFilterBottomSheet(BuildContext context) {
//     final ReportController reportController = Get.find<ReportController>();

//     showModalBottomSheet(
//       context: context,
//       isScrollControlled: true,
//       showDragHandle: true,
//       enableDrag: true,
//       backgroundColor: Theme.of(context).scaffoldBackgroundColor,
//       shape: RoundedRectangleBorder(
//         borderRadius: BorderRadius.vertical(top: Radius.circular(20.r)),
//       ),
//       builder: (context) {
//         return DraggableScrollableSheet(
//           expand: false,
//           initialChildSize: 0.3,
//           minChildSize: 0.3,
//           maxChildSize: 0.9,
//           builder: (context, scrollController) {
//             return Padding(
//               padding: EdgeInsets.all(16.w),
//               child: Column(
//                 mainAxisSize: MainAxisSize.min,
//                 children: [
//                   Expanded(
//                     child: SingleChildScrollView(
//                       controller: scrollController,
//                       child: Column(
//                         mainAxisSize: MainAxisSize.min,
//                         children: [
//                           Padding(
//                             padding: const EdgeInsets.symmetric(horizontal: 15),
//                             child: CustomExpansionTileWidget(
//                               borderColor: kGrayLight,
//                               child: Padding(
//                                 padding: const EdgeInsets.all(0.0),
//                                 child: Row(
//                                   children: [
//                                     const Icon(Iconsax.buildings),
//                                     SizedBox(width: 10.w),
//                                     Text(
//                                       'Departments',
//                                       style: Theme.of(context)
//                                           .textTheme
//                                           .displayMedium
//                                           ?.copyWith(
//                                             fontWeight: FontWeight.w400,
//                                           ),
//                                     ),
//                                     const Spacer(),
//                                     const Icon(Icons.arrow_drop_down_outlined),
//                                   ],
//                                 ),
//                               ),
//                               children: [
//                                 ExpandableViewMoreViewLessContainer(
//                                   collapsedHeight: 80.h,
//                                   buttonColor: kblack,
//                                   buttonTextStyle:
//                                       Theme.of(context).textTheme.displaySmall,
//                                   child: Padding(
//                                     padding: const EdgeInsets.all(8.0),
//                                     child: Wrap(
//                                         spacing: 6.0,
//                                         runSpacing: 0.0,
//                                         children: reportController
//                                             .departmentReport.value.departments!
//                                             .map<Widget>((department) => Chip(
//                                                   label: Text(
//                                                       department.department ??
//                                                           '',
//                                                       style: Theme.of(context)
//                                                           .textTheme
//                                                           .displaySmall
//                                                           ?.copyWith(
//                                                               fontSize: 11.sp)),
//                                                   side: BorderSide.none,
//                                                   backgroundColor:
//                                                       kneon.withOpacity(0.2),
//                                                   elevation: 2,
//                                                 ))
//                                             .toList()),
//                                   ),
//                                 )
//                               ],
//                             ),
//                           ),
//                           adjustHieght(10.h),
//                           ListTile(
//                             leading: const Icon(Iconsax.tick_circle),
//                             title: Text(
//                               'Approved Leaves',
//                               style: Theme.of(context)
//                                   .textTheme
//                                   .displayMedium
//                                   ?.copyWith(
//                                     fontWeight: FontWeight.w400,
//                                   ),
//                             ),
//                             onTap: () {
//                               Navigator.pop(context);
//                             },
//                           ),
//                           ListTile(
//                             leading: const Icon(Iconsax.close_circle),
//                             title: Text(
//                               'Rejected Leaves',
//                               style: Theme.of(context)
//                                   .textTheme
//                                   .displayMedium
//                                   ?.copyWith(
//                                     fontWeight: FontWeight.w400,
//                                   ),
//                             ),
//                             onTap: () {
//                               Navigator.pop(context);
//                             },
//                           ),
//                         ],
//                       ),
//                     ),
//                   ),
//                 ],
//               ),
//             );
//           },
//         );
//       },
//     );
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Row(
//       mainAxisAlignment: MainAxisAlignment.spaceBetween,
//       children: [
//         Row(
//           children: [
//             GestureDetector(
//               onTap: () {
//                 GoRouter.of(context).pop();
//               },
//               child: CircleAvatar(
//                 backgroundColor: Theme.of(context).colorScheme.onPrimary,
//                 child: Icon(
//                   Icons.arrow_back_ios_new,
//                   size: 18.sp,
//                   color: Theme.of(context).colorScheme.onTertiary,
//                 ),
//               ),
//             ),
//             SizedBox(width: 20.w),
//             Text(
//               title,
//               style: Theme.of(context).textTheme.displayMedium,
//             ),
//           ],
//         ),
//         IconButton(
//           icon: const Icon(Iconsax.filter),
//           onPressed: () {
//             Get.find<ReportController>().fetchDepartmentReport();
//             _showFilterBottomSheet(context);
//           },
//         ),
//       ],
//     );
//   }
// }

import 'package:animate_do/animate_do.dart';
import 'package:bizkit/module/attendence/application/controller/ticket/ticket_controller.dart';
import 'package:bizkit/utils/constants/colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:go_router/go_router.dart';
import 'package:iconsax/iconsax.dart';

class AttendenceMsLeavesAppbar extends StatelessWidget {
  final String title;
  final bool? fromDetail;
  const AttendenceMsLeavesAppbar({
    super.key,
    required this.title,
    this.fromDetail = false,
  });

  void _showFilterBottomSheet(BuildContext context) {
    final TicketController reportController = Get.find<TicketController>();
    // Track filter states
    final RxBool showApproved = false.obs;
    final RxBool showRejected = false.obs;
    final RxString selectedDepartment =
        ''.obs; // Changed to RxString instead of RxList
    final RxBool showError = false.obs; // Added to track error state

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      showDragHandle: true,
      enableDrag: true,
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20.r)),
      ),
      builder: (context) {
        return DraggableScrollableSheet(
          expand: false,
          initialChildSize: 0.6,
          minChildSize: 0.4,
          maxChildSize: 0.9,
          builder: (context, scrollController) {
            return Padding(
              padding: EdgeInsets.symmetric(horizontal: 20.w),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Padding(
                    padding: EdgeInsets.symmetric(vertical: 10.h),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text('Filter Leave Requests ',
                            style: Theme.of(context)
                                .textTheme
                                .displaySmall
                                ?.copyWith(fontSize: 15.sp)),
                        TextButton(
                          onPressed: () {
                            showApproved.value = true;
                            showRejected.value = true;
                            selectedDepartment.value =
                                ''; // Reset to empty string
                            showError.value = false; // Reset error state
                          },
                          child: Text(
                            'Reset',
                            style: TextStyle(
                              color: Theme.of(context).colorScheme.primary,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  const Divider(
                    color: kGrayLight,
                    thickness: 1,
                  ),
                  Expanded(
                    child: SingleChildScrollView(
                      controller: scrollController,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          // Status section
                          Padding(
                            padding: EdgeInsets.only(top: 10.h, bottom: 5.h),
                            child: Text('Status',
                                style: Theme.of(context)
                                    .textTheme
                                    .displaySmall
                                    ?.copyWith(fontSize: 14.sp)),
                          ),

                          Padding(
                            padding: EdgeInsets.symmetric(vertical: 10.h),
                            child: Obx(() => Row(
                                  children: [
                                    FilterChip(
                                      selected: showApproved.value,
                                      showCheckmark: false,
                                      avatar: Icon(
                                        Iconsax.tick_circle,
                                        size: 16.sp,
                                        color: showApproved.value
                                            ? Colors.white
                                            : Theme.of(context)
                                                .colorScheme
                                                .primary,
                                      ),
                                      label: Text('Approved',
                                          style: Theme.of(context)
                                              .textTheme
                                              .displaySmall
                                              ?.copyWith(
                                                  color: showApproved.value
                                                      ? Colors.white
                                                      : Theme.of(context)
                                                          .colorScheme
                                                          .onSurface)),
                                      selectedColor:
                                          Theme.of(context).colorScheme.primary,
                                      backgroundColor: Theme.of(context)
                                          .colorScheme
                                          .primary
                                          .withOpacity(0.2),
                                      labelStyle: TextStyle(
                                        color: showApproved.value
                                            ? Colors.white
                                            : Theme.of(context)
                                                .colorScheme
                                                .onSurface,
                                      ),
                                      onSelected: (value) {
                                        showApproved.value = value;
                                      },
                                      side: BorderSide.none,
                                    ),
                                    SizedBox(width: 10.w),
                                    FilterChip(
                                      selected: showRejected.value,
                                      showCheckmark: false,
                                      avatar: Icon(
                                        Iconsax.close_circle,
                                        size: 16.sp,
                                        color: showRejected.value
                                            ? Colors.white
                                            : Colors.redAccent,
                                      ),
                                      label: Text('Rejected',
                                          style: Theme.of(context)
                                              .textTheme
                                              .displaySmall
                                              ?.copyWith(
                                                  color: showRejected.value
                                                      ? kwhite
                                                      : kred)),
                                      selectedColor: kred,
                                      backgroundColor: kred.withOpacity(0.1),
                                      labelStyle: const TextStyle(
                                        color: kred,
                                      ),
                                      onSelected: (value) {
                                        showRejected.value = value;
                                      },
                                      side: BorderSide.none,
                                    ),
                                  ],
                                )),
                          ),

                          const Divider(
                            color: kGrayLight,
                            thickness: 1,
                          ),

                          // Departments section header with info text
                          Padding(
                            padding: EdgeInsets.only(top: 10.h, bottom: 5.h),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  'Departments',
                                  style: Theme.of(context)
                                      .textTheme
                                      .displaySmall
                                      ?.copyWith(fontSize: 14.sp),
                                ),
                                SizedBox(height: 5.h),
                                Flash(
                                  animate: true,
                                  child: Container(
                                    padding: EdgeInsets.all(8.r),
                                    decoration: BoxDecoration(
                                      color: Theme.of(context)
                                          .colorScheme
                                          .primary
                                          .withOpacity(0.1),
                                      borderRadius: BorderRadius.circular(8.r),
                                      border: Border.all(
                                        color: Theme.of(context)
                                            .colorScheme
                                            .primary
                                            .withOpacity(0.3),
                                        width: 1,
                                      ),
                                    ),
                                    child: Row(
                                      children: [
                                        Icon(
                                          Icons.info_outline,
                                          size: 16.sp,
                                          color: Theme.of(context)
                                              .colorScheme
                                              .primary,
                                        ),
                                        SizedBox(width: 8.w),
                                        Expanded(
                                          child: Text(
                                            'You can select only one department at a time',
                                            style: TextStyle(
                                              fontSize: 12.sp,
                                              color: Theme.of(context)
                                                  .colorScheme
                                                  .primary,
                                              fontWeight: FontWeight.w500,
                                            ),
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),

                          SizedBox(height: 10.h),

                          Obx(() {
                            if (reportController
                                .departmentReportLoading.value) {
                              return const Center(
                                child: CircularProgressIndicator(
                                  strokeWidth: 2,
                                ),
                              );
                            } else {
                              return Wrap(
                                spacing: 8.w,
                                runSpacing: 8.h,
                                children: reportController
                                    .departmentReport.value.departments!
                                    .map((department) {
                                  final bool isSelected =
                                      selectedDepartment.value ==
                                          department.department;
                                  return FilterChip(
                                    selected: isSelected,
                                    showCheckmark: false,
                                    label: Text(
                                      department.department ?? '',
                                      style: TextStyle(
                                        fontSize: 12.sp,
                                        color: isSelected
                                            ? Colors.white
                                            : Theme.of(context)
                                                .colorScheme
                                                .onSurface,
                                      ),
                                    ),
                                    selectedColor:
                                        Theme.of(context).colorScheme.primary,
                                    backgroundColor: kneon.withOpacity(0.2),
                                    shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(8.r),
                                      side: const BorderSide(
                                        color: knill,
                                        width: 1,
                                      ),
                                    ),
                                    onSelected: (value) {
                                      if (value) {
                                        selectedDepartment.value =
                                            department.department ?? '';
                                        showError.value = false;
                                      } else {
                                        selectedDepartment.value = '';
                                      }
                                    },
                                  );
                                }).toList(),
                              );
                            }
                          }),
                        ],
                      ),
                    ),
                  ),
                  Container(
                    width: double.infinity,
                    padding: EdgeInsets.symmetric(vertical: 15.h),
                    child: ElevatedButton(
                      onPressed: () {
                        GoRouter.of(context).pop(context);
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Theme.of(context).colorScheme.primary,
                        foregroundColor: Colors.white,
                        padding: EdgeInsets.symmetric(vertical: 15.h),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(10.r),
                        ),
                        elevation: 0,
                      ),
                      child: Text(
                        'Apply Filters',
                        style: Theme.of(context)
                            .textTheme
                            .bodySmall
                            ?.copyWith(fontSize: 13.sp),
                      ),
                    ),
                  ),
                ],
              ),
            );
          },
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Row(
          children: [
            GestureDetector(
              onTap: () {
                GoRouter.of(context).pop();
              },
              child: CircleAvatar(
                backgroundColor: Theme.of(context).colorScheme.onPrimary,
                child: Icon(
                  Icons.arrow_back_ios_new,
                  size: 18.sp,
                  color: Theme.of(context).colorScheme.onTertiary,
                ),
              ),
            ),
            SizedBox(width: 20.w),
            Text(
              title,
              style: Theme.of(context).textTheme.displayMedium,
            ),
          ],
        ),
        // if (fromDetail == false)
        //   GestureDetector(
        //     onTap: () {
        //       Get.find<ReportController>().fetchDepartmentReport();
        //       _showFilterBottomSheet(context);
        //     },
        //     child: Container(
        //       width: 45.w,
        //       height: 45.h,
        //       decoration: BoxDecoration(
        //         shape: BoxShape.circle,
        //         border: Border.all(color: klightgrey),
        //         color: Theme.of(context).colorScheme.onTertiary,
        //       ),
        //       child: const Padding(
        //         padding: EdgeInsets.all(10),
        //         child: Center(
        //           child: Icon(
        //             Iconsax.filter,
        //             size: 20,
        //           ),
        //         ),
        //       ),
        //     ),
        //   )
      ],
    );
  }
}
