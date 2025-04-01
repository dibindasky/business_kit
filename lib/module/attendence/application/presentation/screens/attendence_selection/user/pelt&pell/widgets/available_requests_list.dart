import 'package:bizkit/module/attendence/application/controller/pelt_and_pell/pelt_and_pell_controller.dart';
import 'package:bizkit/module/attendence/application/presentation/screens/attendence_selection/widgets/pell_and_pelt_card_widget.dart';
import 'package:bizkit/utils/constants/constant.dart';
import 'package:bizkit/utils/shimmer/shimmer.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

class AvailableRequestsList extends StatelessWidget {
  const AvailableRequestsList({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    final peltAndPellController = Get.find<PeltAndPellController>();
    return SizedBox(
      height: 200.h,
      child: Obx(() {
        if (peltAndPellController.peltAndPellLoading.value) {
          return Padding(
            padding: const EdgeInsets.all(20),
            child: ShimmerLoader(
              itemCount: 1,
              height: 180.h,
              width: 280.w,
              scrollDirection: Axis.horizontal,
              seprator: kWidth5,
            ),
          );
        } else {
          return ListView.separated(
            scrollDirection: Axis.horizontal,
            itemCount: peltAndPellController.peltAndPellDetailsList.length,
            // physics: const NeverScrollableScrollPhysics(),
            shrinkWrap: false,
            itemBuilder: (context, index) {
              final data = peltAndPellController
                  .peltAndPellDetailsList[index].availablePellAndPelt;
              return PellAndPeltCard(
                isDefault: data?.isDefault,
                loginTime: data?.loginTime,
                logoutTime: data?.logoutTime,
                fromDate: data?.fromDate,
                toDate: data?.toDate,
                workMode: data?.workMode ?? 'N/A',
              );
            },
            separatorBuilder: (context, index) => const SizedBox(),
          );
        }
      }),
    );
  }
}
