import 'package:bizkit/module/attendence/application/controller/pelt_and_pell/pelt_and_pell_controller.dart';
import 'package:bizkit/module/attendence/application/presentation/screens/attendence_selection/user/pelt&pell/widgets/available_requests_list.dart';
import 'package:bizkit/module/attendence/application/presentation/screens/attendence_selection/user/pelt&pell/widgets/pending_requests_list.dart';
import 'package:bizkit/utils/constants/colors.dart';
import 'package:bizkit/utils/constants/constant.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'widgets/pelt_and_pell_appbar.dart';

class AttendencePeltAndPellScreen extends StatelessWidget {
  const AttendencePeltAndPellScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final peltAndPellController = Get.find<PeltAndPellController>();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      peltAndPellController.fetchAvailblePellAndPelReq('accepted');
      peltAndPellController.fetchPendingPellAndPelReq('pending');
    });
    return Scaffold(
      body: SafeArea(
        child: RefreshIndicator(
          onRefresh: () async {
             peltAndPellController.fetchPendingPellAndPelReq('pending');
             peltAndPellController.fetchAvailblePellAndPelReq('accepted');
          },
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 15.0, vertical: 5),
            child: Obx(
              () => ListView(
                physics: const AlwaysScrollableScrollPhysics(),
                children: [
                  const AttendencePeltAndPellAppbar(title: 'PELT & PELL'),
                  kHeight20,
                  if (peltAndPellController.pellAndPeltPendingList.isNotEmpty)
                    Text(
                      'Pending Request',
                      style: Theme.of(context)
                          .textTheme
                          .displaySmall
                          ?.copyWith(fontSize: 15.sp),
                    ),
                  adjustHieght(
                      peltAndPellController.pellAndPeltPendingList.isNotEmpty
                          ? 8.h
                          : 0),
                  if (peltAndPellController.pellAndPeltPendingList.isNotEmpty)
                    const PendingRequestsList(),
                  adjustHieght(10.h),
                  Text(
                    'Available Request',
                    style: Theme.of(context)
                        .textTheme
                        .displaySmall
                        ?.copyWith(fontSize: 15.sp),
                  ),
                  adjustHieght(8.h),
                  const AvailableRequestsList(),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
