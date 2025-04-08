import 'package:bizkit/module/attendence/application/controller/pelt_and_pell/pelt_and_pell_controller.dart';
import 'package:bizkit/module/attendence/application/presentation/screens/attendence_selection/widgets/pell_and_pelt_card_widget.dart';
import 'package:bizkit/utils/constants/colors.dart';
import 'package:bizkit/utils/shimmer/shimmer.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

class AvailableRequestsList extends StatelessWidget {
  const AvailableRequestsList({super.key});

  @override
  Widget build(BuildContext context) {
    final peltAndPellController = Get.find<PeltAndPellController>();
    return Obx(() {
      if (peltAndPellController.peltAndPellLoading.value) {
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
        return SizedBox(
          width: double.infinity,
          child: SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: peltAndPellController.peltAndPellDetailsList
                  .map((data) => PellAndPeltCard(
                    isExpired: data.availablePellAndPelt?.isExpiredAvailblePellAndPelt(),
                        isDefault: data.availablePellAndPelt?.isDefault,
                        loginTime: data.availablePellAndPelt?.loginTime,
                        logoutTime: data.availablePellAndPelt?.logoutTime,
                        fromDate: data.availablePellAndPelt?.fromDate,
                        toDate: data.availablePellAndPelt?.toDate,
                        workMode: data.availablePellAndPelt?.workMode ?? 'N/A',
                      ))
                  .toList(),
            ),
          ),
        );
      }
    });
  }
}
