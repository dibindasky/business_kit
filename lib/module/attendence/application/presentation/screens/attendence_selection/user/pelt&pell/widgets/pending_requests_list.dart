import 'package:bizkit/module/attendence/application/controller/pelt_and_pell/pelt_and_pell_controller.dart';
import 'package:bizkit/module/attendence/application/presentation/screens/attendence_selection/widgets/pell_and_pelt_card_widget.dart';
import 'package:bizkit/module/attendence/domain/model/pelt_and_pell/pending_pell_and_pelt_req/pending_pell_and_pelt_req.dart';
import 'package:bizkit/utils/constants/colors.dart';
import 'package:bizkit/utils/constants/constant.dart';
import 'package:bizkit/utils/shimmer/shimmer.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

class PendingRequestsList extends StatelessWidget {
  const PendingRequestsList({super.key});

  @override
  Widget build(BuildContext context) {
    final peltAndPellController = Get.find<PeltAndPellController>();
    return Obx(
      () {
        if (peltAndPellController.pellAndPeltPendingLoading.value) {
          return SizedBox(
            width: double.infinity,
            child: SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: List.generate(
                  4,
                  (index) => Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      ShimmerLoaderTile(
                        height: 200.h,
                        width: 260.h,
                      ),
                      adjustWidth(10.w),
                    ],
                  ),
                ),
              ),
            ),
          );
        } else {
          return SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Row(
              children: peltAndPellController.pellAndPeltPendingList
                  .map(
                    (data) => Padding(
                      padding: EdgeInsets.only(right: 8.w),
                      child: PellAndPeltCard(
                        isExpired:data.isExpiredPendingPellAndPelt(),
                        workMode: data.workMode ?? 'N/A',
                        loginTime: data.loginTime,
                        logoutTime: data.logoutTime,
                        fromDate: data.fromDate,
                        toDate: data.toDate,
                      ),
                    ),
                  )
                  .toList(),
            ),
          );
        }
      },
    );
  }
}
