import 'package:bizkit/module/attendence/application/controller/pelt_and_pell/pelt_and_pell_controller.dart';
import 'package:bizkit/module/attendence/domain/model/pelt_and_pell/own_pelt_and_pell_details/pell_and_pelt_details.dart';
import 'package:bizkit/utils/constants/colors.dart';
import 'package:bizkit/utils/constants/constant.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'widgets/pelt_and_pell_appbar.dart';
import 'widgets/pelt_and_pell_card.dart';

class AttendencePeltAndPellScreen extends StatelessWidget {
  const AttendencePeltAndPellScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final peltAndPellController = Get.find<PeltAndPellController>();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      peltAndPellController.fetchPeltAndPellDetails();
      peltAndPellController.fetchPendingPellAndPelReq('pending');
    });
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 15.0, vertical: 5),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const AttendencePeltAndPellAppbar(
                  title: 'PELT & PELL',
                ),
                kHeight10,
                peltAndPellController.pellAndPeltPendingList.isNotEmpty
                    ? Text(
                        'Pending Request',
                        style: Theme.of(context)
                            .textTheme
                            .displaySmall
                            ?.copyWith(fontSize: 15.sp),
                      )
                    : const SizedBox(),
                adjustHieght(
                    peltAndPellController.pellAndPeltPendingList.isNotEmpty
                        ? 8.h
                        : 0),
                peltAndPellController.pellAndPeltPendingList.isNotEmpty
                    ? SizedBox(
                        height: 180.h,
                        child: Obx(() => ListView.separated(
                              scrollDirection: Axis.horizontal,
                              itemCount: peltAndPellController
                                  .pellAndPeltPendingList.length,
                              itemBuilder: (context, index) {
                                final data = peltAndPellController
                                    .pellAndPeltPendingList[index];
                                return Card(
                                  elevation: 0,
                                  child: Container(
                                    width:
                                        280.w, // Adjust width for better layout
                                    decoration: BoxDecoration(
                                        borderRadius: BorderRadius.circular(12),
                                        color: kwhite),
                                    child: Padding(
                                      padding: EdgeInsets.all(12.w),
                                      child: Column(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        mainAxisAlignment:
                                            MainAxisAlignment.center,
                                        children: [
                                          buildInfoRow(Icons.login, "Login",
                                              data.loginTime ?? '', context),
                                          buildInfoRow(Icons.logout, "Logout",
                                              data.logoutTime ?? '', context),
                                          buildInfoRow(
                                              Icons.date_range,
                                              "From Date",
                                              data.fromDate ?? '',
                                              context),
                                          buildInfoRow(
                                              Icons.date_range,
                                              "To Date",
                                              data.toDate ?? '',
                                              context),
                                          Row(
                                            children: [
                                              Container(
                                                padding:
                                                    const EdgeInsets.all(8),
                                                decoration: BoxDecoration(
                                                  color: Theme.of(context)
                                                      .colorScheme
                                                      .onTertiary
                                                      .withOpacity(0.1),
                                                  borderRadius:
                                                      BorderRadius.circular(8),
                                                ),
                                                child: Icon(
                                                  Icons.note,
                                                  size: 14.w,
                                                  color: Theme.of(context)
                                                      .colorScheme
                                                      .onTertiary,
                                                ),
                                              ),
                                              SizedBox(width: 6.w),
                                              Expanded(
                                                child: Text(
                                                  data.reason ?? '',
                                                  maxLines:
                                                      1, // Limits to 2 lines
                                                  overflow: TextOverflow
                                                      .ellipsis, // Adds "..." if text overflows
                                                  softWrap: true,
                                                  style: Theme.of(context)
                                                      .textTheme
                                                      .displaySmall,
                                                ),
                                              )
                                            ],
                                          )
                                        ],
                                      ),
                                    ),
                                  ),
                                );
                              },
                              separatorBuilder: (context, index) =>
                                  SizedBox(width: 10.w),
                            )),
                      )
                    : const SizedBox(),
                adjustHieght(10.h),
                Text(
                  'Available Request',
                  style: Theme.of(context)
                      .textTheme
                      .displaySmall
                      ?.copyWith(fontSize: 15.sp),
                ),
                adjustHieght(8.h),
                SizedBox(
                  height: khieght * .9,
                  child: Padding(
                    padding: const EdgeInsets.only(bottom: 30),
                    child: ListView.separated(
                        physics: const NeverScrollableScrollPhysics(),
                        shrinkWrap: false,
                        itemBuilder: (context, index) =>
                            AttendencePeltAndPellCard(
                                peltAndPellDetails: peltAndPellController
                                    .peltAndPellDetailsList[index]),
                        separatorBuilder: (context, index) => kHeight5,
                        itemCount: peltAndPellController
                            .peltAndPellDetailsList.length),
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

Widget buildInfoRow(
    IconData icon, String label, String value, BuildContext context,
    {int maxLines = 1}) {
  return Padding(
    padding: EdgeInsets.symmetric(vertical: 2.h),
    child: Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          padding: const EdgeInsets.all(8),
          decoration: BoxDecoration(
            color: Theme.of(context).colorScheme.primary.withOpacity(0.1),
            borderRadius: BorderRadius.circular(8),
          ),
          child: Icon(
            icon,
            size: 14.w,
            color: Theme.of(context).colorScheme.primary,
          ),
        ),
        SizedBox(width: 6.w),
        Expanded(
          child: Text(
            label,
            maxLines: maxLines,
            overflow: TextOverflow.ellipsis,
            style: Theme.of(context).textTheme.displaySmall,
          ),
        ),
        Text(':', style: Theme.of(context).textTheme.displaySmall),
        Expanded(
          child: Text(
            " $value",
            maxLines: maxLines,
            overflow: TextOverflow.ellipsis,
            style: Theme.of(context).textTheme.displaySmall,
          ),
        ),
      ],
    ),
  );
}
