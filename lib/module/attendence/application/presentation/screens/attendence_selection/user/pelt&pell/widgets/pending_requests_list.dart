import 'package:bizkit/module/attendence/application/controller/pelt_and_pell/pelt_and_pell_controller.dart';
import 'package:bizkit/module/attendence/application/presentation/screens/attendence_selection/widgets/pell_and_pelt_card_widget.dart';
import 'package:bizkit/utils/constants/colors.dart';
import 'package:bizkit/utils/constants/constant.dart';
import 'package:bizkit/utils/shimmer/shimmer.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

class PendingRequestsList extends StatelessWidget {
  const PendingRequestsList({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    final peltAndPellController = Get.find<PeltAndPellController>();
    return SizedBox(
      height: 200.h,
      child: Obx(
        () {
          if (peltAndPellController.pellAndPeltPendingLoading.value) {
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
              itemCount: peltAndPellController.pellAndPeltPendingList.length,
              itemBuilder: (context, index) {
                final data =
                    peltAndPellController.pellAndPeltPendingList[index];
                return PellAndPeltCard(
                    workMode: data.workMode ?? 'N/A',
                    loginTime: data.loginTime,
                    logoutTime: data.logoutTime,
                    fromDate: data.fromDate,
                    toDate: data.toDate);
              },
              separatorBuilder: (context, index) => const SizedBox(),
            );
          }
        },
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
