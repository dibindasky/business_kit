// ignore_for_file: must_be_immutable

import 'package:bizkit/module/attendence/application/controller/report/report_controller.dart';
import 'package:bizkit/module/attendence/application/presentation/screens/attendence_selection/user/report/widgets/report_success_dialog.dart';
import 'package:bizkit/module/attendence/domain/model/report/employee_side/department_report_model/department.dart';
import 'package:bizkit/utils/constants/colors.dart';
import 'package:bizkit/utils/constants/constant.dart';
import 'package:bizkit/utils/dailog.dart';
import 'package:bizkit/utils/loading_indicator/loading_animation.dart';
import 'package:bizkit/utils/text_field/auto_fill_text_field.dart';
import 'package:bizkit/utils/text_field/textform_field.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:go_router/go_router.dart';
import 'package:iconsax/iconsax.dart';

import '../../../../../../../../../utils/widgets/event_button.dart';

class AttendenceCreateNewReportScreen extends StatefulWidget {
  const AttendenceCreateNewReportScreen({super.key});

  @override
  State<AttendenceCreateNewReportScreen> createState() =>
      _AttendenceCreateNewReportScreenState();
}

class _AttendenceCreateNewReportScreenState
    extends State<AttendenceCreateNewReportScreen> {
  String? reportType;
  // String? departmentType;
  final reportController = Get.find<ReportController>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 14.0, vertical: 5),
            child: Column(
              children: [
                Row(
                  children: [
                    GestureDetector(
                      onTap: () {
                        GoRouter.of(context).pop(context);
                      },
                      child: CircleAvatar(
                        backgroundColor:
                            Theme.of(context).colorScheme.onPrimary,
                        child: Icon(
                          Icons.arrow_back_ios_new,
                          size: 18.sp,
                          color: Theme.of(context).colorScheme.onTertiary,
                        ),
                      ),
                    ),
                    adjustWidth(20.w),
                    Text(
                      'New Report',
                      style: Theme.of(context).textTheme.displayMedium,
                    ),
                  ],
                ),
                adjustHieght(15.h),
                Form(
                  key: reportController.formKey,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Padding(
                        padding: const EdgeInsets.only(left: 5, right: 10),
                        child: AutocompleteTextField(
                          controller: reportController.reportAboutController,
                          autoValidateMode: AutovalidateMode.onUserInteraction,
                          validate: Validate.notNull,
                          hintText: 'About Report',
                          label: 'About Report',
                        ),
                      ),
                      // adjustHieght(15.h),
                      Obx(() => Card(
                            elevation: 0,
                            child: Container(
                                width: 320.w,
                                height: 45.h,
                                decoration: BoxDecoration(
                                    borderRadius: kBorderRadius10,
                                    border: Border.all(
                                        color: reportController
                                                    .departmentErrorCheckk
                                                    .value &&
                                                (reportController
                                                        .selectedDepartment
                                                        .value
                                                        .id
                                                        ?.isEmpty ??
                                                    true)
                                            ? kred
                                            : kGreyNormal.withOpacity(0.4))),
                                child: Obx(() {
                                  return DropdownButtonHideUnderline(
                                    child: DropdownButton<Department>(
                                      isExpanded: true,
                                      icon: Padding(
                                        padding: const EdgeInsets.symmetric(
                                            horizontal: 15),
                                        child: reportController
                                                .departmentReportLoading.value
                                            ? const SizedBox(
                                                height: 25,
                                                width: 25,
                                                child:
                                                    CircularProgressIndicator())
                                            : const Icon(Icons
                                                .keyboard_arrow_down_rounded),
                                      ),
                                      hint: Padding(
                                        padding: const EdgeInsets.symmetric(
                                            horizontal: 17),
                                        child: Text(
                                          reportController.selectedDepartment
                                                  .value.department ??
                                              'Department',
                                          style: Theme.of(context)
                                              .textTheme
                                              .displaySmall,
                                        ),
                                      ),
                                      items: reportController.departmentReport
                                              .value.departments
                                              ?.map<
                                                      DropdownMenuItem<
                                                          Department>>(
                                                  (Department dept) {
                                            return DropdownMenuItem<Department>(
                                              value:
                                                  dept, // Extract department name
                                              child: Text(
                                                dept.department ?? '',
                                                style: Theme.of(context)
                                                    .textTheme
                                                    .displaySmall,
                                              ),
                                            );
                                          }).toList() ??
                                          [],
                                      onChanged: (Department? value) {
                                        if (value != null) {
                                          reportController
                                              .selectedDepartment.value = value;
                                        }
                                      },
                                    ),
                                  );
                                })),
                          )),
                      adjustHieght(5.h),
                      Padding(
                        padding: const EdgeInsets.only(left: 5, right: 10),
                        child: AutocompleteTextField(
                          validate: Validate.notNull,
                          autoValidateMode: AutovalidateMode.onUserInteraction,
                          controller: reportController.reportSolutionController,
                          label: 'Report Description',
                          hintText: 'write here',
                        ),
                      ),
                      adjustHieght(5.h),
                      Padding(
                        padding: const EdgeInsets.only(left: 7),
                        child: Text(
                          'Attachments',
                          style: Theme.of(context)
                              .textTheme
                              .displaySmall
                              ?.copyWith(
                                fontSize: 14,
                                fontWeight: FontWeight.w400,
                              ),
                        ),
                      ),
                      if (reportController.selectedFiles.isEmpty)
                        // adjustHieght(5.h),
                        Obx(
                          () {
                            if (reportController.selectedFiles.isEmpty) {
                              return GestureDetector(
                                  onTap: reportController.pickFiles,
                                  child: Card(
                                    elevation: 0,
                                    child: Container(
                                      width: double.infinity,
                                      height: 120.h,
                                      decoration: BoxDecoration(
                                        borderRadius: kBorderRadius15,
                                      ),
                                      child: Row(
                                        mainAxisAlignment:
                                            MainAxisAlignment.center,
                                        children: [
                                          const Icon(Icons.file_upload_outlined,
                                              color: kneon),
                                          adjustWidth(20.w),
                                          Column(
                                            mainAxisAlignment:
                                                MainAxisAlignment.center,
                                            crossAxisAlignment:
                                                CrossAxisAlignment.center,
                                            children: [
                                              Text(
                                                'Browse File or Upload',
                                                style: Theme.of(context)
                                                    .textTheme
                                                    .displaySmall,
                                              ),
                                              const SizedBox(height: 5),
                                              Text(
                                                'Allowed file types: JPG, PDF\nonly Files under 1 Mb can be uploaded',
                                                style: Theme.of(context)
                                                    .textTheme
                                                    .displaySmall
                                                    ?.copyWith(
                                                        color: kGreyNormal,
                                                        fontSize: 10),
                                                textAlign: TextAlign.center,
                                              ),
                                            ],
                                          )
                                        ],
                                      ),
                                    ),
                                  ));
                            } else {
                              return kempty;
                            }
                          },
                        ),
                      Obx(() {
                        if (reportController.selectedFiles.isNotEmpty) {
                          return Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              adjustHieght(10.h),
                              Text('Selected Files:',
                                  style:
                                      Theme.of(context).textTheme.displaySmall),
                              adjustHieght(10.h),
                              SingleChildScrollView(
                                scrollDirection: Axis.horizontal,
                                child: Row(children: [
                                  GestureDetector(
                                    onTap: reportController.pickFiles,
                                    child: SizedBox(
                                      width: 109.w,
                                      height: 60.h,
                                      child: Card(
                                        elevation: 0,
                                        margin: EdgeInsets.only(right: 10.w),
                                        child: Padding(
                                          padding: const EdgeInsets.all(12.0),
                                          child: Column(
                                            children: [
                                              Icon(
                                                Iconsax.add,
                                                color: kneon,
                                                size: 30.w,
                                              ),
                                              Text(
                                                'Add File',
                                                maxLines: 1,
                                                softWrap: true,
                                                style: Theme.of(context)
                                                    .textTheme
                                                    .displaySmall
                                                    ?.copyWith(fontSize: 9),
                                              ),
                                            ],
                                          ),
                                        ),
                                      ),
                                    ),
                                  ),
                                  ...reportController.selectedFiles
                                      .map(
                                        (file) => Stack(
                                          children: [
                                            SizedBox(
                                              width: 109.w,
                                              height: 60.h,
                                              child: Card(
                                                elevation: 0,
                                                margin: EdgeInsets.only(
                                                    right: 10.w),
                                                child: Padding(
                                                  padding: const EdgeInsets.all(
                                                      12.0),
                                                  child: Column(
                                                    children: [
                                                      Icon(
                                                        Iconsax.document_copy5,
                                                        color: kneon,
                                                        size: 30.w,
                                                      ),
                                                      Text(
                                                        file.name,
                                                        maxLines: 1,
                                                        softWrap: true,
                                                        style: Theme.of(context)
                                                            .textTheme
                                                            .displaySmall
                                                            ?.copyWith(
                                                                fontSize: 9),
                                                      ),
                                                    ],
                                                  ),
                                                ),
                                              ),
                                            ),
                                          ],
                                        ),
                                      )
                                      .toList(),
                                ]),
                              ),
                            ],
                          );
                        } else {
                          return kempty;
                        }
                      }),
                      adjustHieght(50.h),
                      Obx(() => Center(
                            child: reportController.createReportLoading.value
                                ? const LoadingAnimation()
                                : EventButton(
                                    width: kwidth * 0.6,
                                    color: neonNewLinearGradient,
                                    text: 'Submit',
                                    textColr: kwhite,
                                    onTap: () {
                                      reportController.createReport(context);
                                    },
                                  ),
                          )),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
