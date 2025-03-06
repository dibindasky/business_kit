import 'package:bizkit/module/attendence/domain/model/leaves/leaves_responce/request.dart';
import 'package:bizkit/utils/constants/constant.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../../../../../../../utils/constants/colors.dart';
import 'appbar.dart';

class AttendenceMsLeaveRequestDetailedViewScreen extends StatelessWidget {
  final Request? leaveRequests;
  const AttendenceMsLeaveRequestDetailedViewScreen({
    super.key,
    this.leaveRequests,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 14.0, vertical: 5),
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const AttendenceMsLeavesAppbar(title: 'Leaves Requests'),
                adjustHieght(20.h),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Leave Type',
                      style: Theme.of(context)
                          .textTheme
                          .displaySmall
                          ?.copyWith(fontSize: 14.sp),
                    ),
                    adjustHieght(5.h),
                    Card(
                      elevation: 0,
                      child: Container(
                        width: 320.w,
                        height: 40.h,
                        decoration: BoxDecoration(
                          borderRadius: kBorderRadius5,
                        ),
                        child: Padding(
                          padding: const EdgeInsets.all(12.0),
                          child: Text('${leaveRequests?.leaveCategory}',
                              style: Theme.of(context).textTheme.displaySmall),
                        ),
                      ),
                    ),
                  ],
                ),
                adjustHieght(5.h),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Date',
                      style: Theme.of(context)
                          .textTheme
                          .displaySmall
                          ?.copyWith(fontSize: 14.sp),
                    ),
                    adjustHieght(5.h),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.start,
                      children: [
                        Card(
                          elevation: 0,
                          child: Container(
                            width: 150.w,
                            height: 50.h,
                            decoration: BoxDecoration(
                              borderRadius: kBorderRadius5,
                            ),
                            child: Padding(
                              padding: const EdgeInsets.only(left: 12),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Text(
                                    'From :',
                                    style: Theme.of(context)
                                        .textTheme
                                        .displaySmall,
                                  ),
                                  adjustHieght(4.h),
                                  Text(
                                    '14-06-24',
                                    style: Theme.of(context)
                                        .textTheme
                                        .displaySmall,
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ),
                        adjustWidth(10.w),
                        Expanded(
                          child: Card(
                            elevation: 0,
                            child: Container(
                              width: 150.w,
                              height: 50.h,
                              decoration: BoxDecoration(
                                borderRadius: kBorderRadius5,
                              ),
                              child: Padding(
                                padding: const EdgeInsets.only(left: 12),
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    Text(
                                      'To :',
                                      style: Theme.of(context)
                                          .textTheme
                                          .displaySmall,
                                    ),
                                    adjustHieght(4.h),
                                    Text(
                                      '17-06-24',
                                      style: Theme.of(context)
                                          .textTheme
                                          .displaySmall,
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                    adjustHieght(20.h),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Reason',
                          style: Theme.of(context)
                              .textTheme
                              .displaySmall
                              ?.copyWith(fontSize: 14.sp),
                        ),
                        adjustHieght(5.h),
                        Card(
                          elevation: 0,
                          child: Container(
                            width: 320.w,
                            height: 90.h,
                            decoration: BoxDecoration(
                              borderRadius: kBorderRadius5,
                            ),
                            child: Padding(
                              padding: const EdgeInsets.all(12.0),
                              child: Text(
                                'Getting Operated for sinusitis.',
                                style: Theme.of(context).textTheme.displaySmall,
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
                adjustHieght(20.h),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Attachments :',
                      style: Theme.of(context)
                          .textTheme
                          .displaySmall
                          ?.copyWith(fontSize: 14.sp),
                    ),
                    adjustHieght(5.h),
                    Row(
                      children: [
                        Card(
                          elevation: 0,
                          child: Container(
                            width: 75.w,
                            height: 70.h,
                            decoration: BoxDecoration(
                              borderRadius: kBorderRadius5,
                            ),
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Image.asset(
                                  attendenceSolidPdfImg,
                                  color: kneonDark,
                                  width: 30.w,
                                  height: 30.h,
                                ),
                                adjustWidth(5.h),
                                Text(
                                  textAlign: TextAlign.center,
                                  'Medical position.pdf',
                                  style: Theme.of(context)
                                      .textTheme
                                      .displaySmall
                                      ?.copyWith(fontSize: 8.sp),
                                )
                              ],
                            ),
                          ),
                        ),
                        adjustWidth(10.h),
                        Card(
                          elevation: 0,
                          child: Container(
                            width: 75.w,
                            height: 70.h,
                            decoration: BoxDecoration(
                              borderRadius: kBorderRadius5,
                            ),
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Image.asset(
                                  attendenceMedicalBillImg,
                                  width: 45.w,
                                  height: 45.h,
                                ),
                                adjustWidth(5.h),
                                Text(
                                  maxLines: 2,
                                  softWrap: true,
                                  textAlign: TextAlign.center,
                                  'Medical bill.JPG',
                                  style: Theme.of(context)
                                      .textTheme
                                      .displaySmall
                                      ?.copyWith(fontSize: 8.sp),
                                )
                              ],
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
                adjustHieght(35.h),
                // Text(
                //   'Leave History',
                //   style: Theme.of(context)
                //       .textTheme
                //       .displaySmall
                //       ?.copyWith(fontSize: 14.sp),
                // ),
                // adjustHieght(15.h),
                // SizedBox(
                //   height: khieght * .5,
                //   child: ListView.separated(
                //     separatorBuilder: (context, index) => kHeight5,
                //     itemCount: 12,
                //     shrinkWrap: true,
                //     itemBuilder: (context, index) => Card(
                //       elevation: 0,
                //       child: Container(
                //         width: 390.w,
                //         height: 130.h,
                //         decoration: BoxDecoration(
                //           borderRadius: kBorderRadius10,
                //           // color: lightColr,
                //         ),
                //         child: Padding(
                //           padding: const EdgeInsets.symmetric(
                //             vertical: 0,
                //             horizontal: 5,
                //           ),
                //           child: Padding(
                //             padding: const EdgeInsets.all(8.0),
                //             child: Column(
                //               mainAxisAlignment: MainAxisAlignment.center,
                //               crossAxisAlignment: CrossAxisAlignment.start,
                //               children: [
                //                 Row(
                //                   mainAxisAlignment:
                //                       MainAxisAlignment.spaceBetween,
                //                   children: [
                //                     Text('Date',
                //                         style: Theme.of(context)
                //                             .textTheme
                //                             .displaySmall),
                //                     Text('Pendings',
                //                         style: Theme.of(context)
                //                             .textTheme
                //                             .displaySmall
                //                             ?.copyWith(color: kyellow)),
                //                   ],
                //                 ),
                //                 adjustHieght(15.h),
                //                 Text('06 Dec 2023 - 09 Dec 2023',
                //                     style: Theme.of(context)
                //                         .textTheme
                //                         .displayMedium
                //                         ?.copyWith(fontSize: 13)),
                //                 adjustHieght(10.h),
                //                 Padding(
                //                   padding: const EdgeInsets.only(right: 45),
                //                   child: Row(
                //                     mainAxisAlignment:
                //                         MainAxisAlignment.spaceBetween,
                //                     children: [
                //                       Text('Apply Days',
                //                           style: Theme.of(context)
                //                               .textTheme
                //                               .displaySmall
                //                               ?.copyWith(fontSize: 11)),
                //                       Text('Approved by',
                //                           style: Theme.of(context)
                //                               .textTheme
                //                               .displaySmall
                //                               ?.copyWith(fontSize: 11)),
                //                     ],
                //                   ),
                //                 ),
                //                 adjustHieght(8.h),
                //                 Padding(
                //                   padding: const EdgeInsets.only(right: 45),
                //                   child: Row(
                //                     mainAxisAlignment:
                //                         MainAxisAlignment.spaceBetween,
                //                     children: [
                //                       Text(
                //                         '3 Days',
                //                         style: Theme.of(context)
                //                             .textTheme
                //                             .displayMedium
                //                             ?.copyWith(fontSize: 12),
                //                       ),
                //                       Text(
                //                         'Arun',
                //                         style: Theme.of(context)
                //                             .textTheme
                //                             .displayMedium
                //                             ?.copyWith(fontSize: 12),
                //                       ),
                //                     ],
                //                   ),
                //                 ),
                //               ],
                //             ),
                //           ),
                //         ),
                //       ),
                //     ),
                //   ),
                // ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
