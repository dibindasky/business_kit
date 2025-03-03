import 'package:bizkit/module/attendence/application/controller/pelt_and_pell/pelt_and_pell_controller.dart';
// import 'package:bizkit/module/module_manager/application/controller/profile_controller/profile_controller.dart';
import 'package:bizkit/utils/animations/expansion_tile.dart';
import 'package:bizkit/utils/constants/colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import '../../../../../../../domain/model/pelt_and_pell/own_pelt_and_pell_details/pell_and_pelt_details.dart';

class AttendencePeltAndPellCard extends StatelessWidget {
  const AttendencePeltAndPellCard(
      {super.key, required this.peltAndPellDetails});

  final PeltAndPellDetails peltAndPellDetails;

  @override
  Widget build(BuildContext context) {
    final availablePellAndPelt = peltAndPellDetails.availablePellAndPelt;
    // final profileController = Get.find<ProfileController>();
    // if (availablePellAndPelt == null) {
    //   return const SizedBox(); // Hide if data is unavailable
    // }

    return Card(
      elevation: 0,
      child: CustomExpansionTileWidget(
        borderColor: kneon,
        isBorder: true,
        isExpandable: true,

        // expansionColor: kneon.withOpacity(0.1),
        child: Padding(
          padding: EdgeInsets.symmetric(vertical: 10.h, horizontal: 12.w),
          child: Row(
            children: [
              const SizedBox(height: 35),
              // CircleAvatar(
              //   radius: 20.r,
              //   backgroundColor: kneon.withOpacity(0.2),
              //   child: Text(
              //     profileController.name.value.isNotEmpty
              //         ? profileController.name.value
              //             .substring(0, 2)
              //             .toUpperCase()
              //         : '?',
              //     style:
              //         TextStyle(fontSize: 14.sp, fontWeight: FontWeight.bold),
              //   ),
              // ),
              SizedBox(width: 8.w),
              Expanded(
                  child: Row(
                children: [
                  Text(
                    availablePellAndPelt?.loginTime ?? '',
                    style: Theme.of(context)
                        .textTheme
                        .displayMedium
                        ?.copyWith(fontSize: 12.sp),
                  ),
                  Text(
                    (availablePellAndPelt?.logoutTime?.isNotEmpty ?? false) &&
                            (availablePellAndPelt?.loginTime?.isNotEmpty ??
                                false)
                        ? ' - '
                        : 'N/A',
                    style: Theme.of(context)
                        .textTheme
                        .displayMedium
                        ?.copyWith(fontSize: 12.sp),
                  ),
                  Text(
                    availablePellAndPelt?.logoutTime ?? '',
                    style: Theme.of(context)
                        .textTheme
                        .displayMedium
                        ?.copyWith(fontSize: 12.sp),
                  ),
                ],
              )
                  //  Text(
                  //   profileController.name.value.isNotEmpty
                  //       ? profileController.name.value
                  //       : 'Unknown User',
                  //   style: Theme.of(context)
                  //       .textTheme
                  //       .bodyLarge
                  //       ?.copyWith(fontSize: 14.sp),
                  // ),
                  ),
              Text(
                availablePellAndPelt?.shift?.toUpperCase() ?? 'N/A',
                style: Theme.of(context)
                    .textTheme
                    .displayMedium
                    ?.copyWith(fontSize: 12.sp),
              ),
            ],
          ),
        ),
        children: [
          _infoRow(
              title: 'From',
              value: availablePellAndPelt?.fromDate,
              icon: Icons.date_range,
              context: context),
          _infoRow(
              title: 'To',
              value: availablePellAndPelt?.toDate,
              icon: Icons.date_range,
              context: context),
          // _infoRow(
          //     title: 'Login',
          //     value: availablePellAndPelt?.loginTime,
          //     icon: Icons.login,
          //     context: context),
          // _infoRow(
          //     title: 'Logout',
          //     value: availablePellAndPelt?.logoutTime,
          //     icon: Icons.logout,
          //     context: context),
          FutureBuilder(
            future: Get.find<PeltAndPellController>().getCityFromLatLng(
                availablePellAndPelt?.locationCoordinates ?? []),
            builder: (context, snapshot) {
              return _infoRow(
                  title: 'Location',
                  value: snapshot.data ?? 'N/A',
                  icon: Icons.location_on,
                  context: context);
            },
          ),
        ],
      ),
    );
  }

  Widget _infoRow(
      {required String title,
      String? value,
      required IconData icon,
      required BuildContext context}) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: 3.h, horizontal: 10),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: kneon.withOpacity(0.1),
              borderRadius: BorderRadius.circular(8),
            ),
            child: Icon(
              icon,
              size: 14.w,
              color: kneon,
            ),
          ),
          SizedBox(width: 6.w),
          Text('$title: ', style: Theme.of(context).textTheme.displaySmall),
          adjustWidth(5.w),
          Expanded(
            child: Text(value ?? 'N/A',
                style: Theme.of(context).textTheme.displaySmall),
          ),
        ],
      ),
    );
  }
}
