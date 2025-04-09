import 'package:bizkit/core/routes/routes.dart';
import 'package:bizkit/module/attendence/application/controller/pelt_and_pell/pelt_and_pell_controller.dart';
import 'package:bizkit/module/attendence/domain/model/pelt_and_pell/available_ms_pell_and_pelt/available_pell_and_pelt.dart';
import 'package:bizkit/utils/constants/colors.dart';
import 'package:bizkit/utils/constants/constant.dart';
import 'package:bizkit/utils/refresh_indicator/refresh_custom.dart';
import 'package:bizkit/utils/shimmer/shimmer.dart';
import 'package:bizkit/utils/snackbar/flutter_toast.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:go_router/go_router.dart';

import 'widgets/pelt_and_pell_appbar.dart';

class AttendenceMsPeltAndPellScreen extends StatefulWidget {
  const AttendenceMsPeltAndPellScreen({super.key});

  @override
  State<AttendenceMsPeltAndPellScreen> createState() =>
      _AttendenceMsPeltAndPellScreenState();
}

class _AttendenceMsPeltAndPellScreenState
    extends State<AttendenceMsPeltAndPellScreen> {
  final pellAndPeltController = Get.find<PeltAndPellController>();
  String? selectDepartment;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: RefreshIndicator(
        onRefresh: () async {
          pellAndPeltController.getAvailableMsPellAndPelt();
        },
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 15.0, vertical: 10),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const AttendenceMsPeltAndPellAppbar(title: 'PELT & PELL'),
                GestureDetector(
                  onTap: () {
                    GoRouter.of(context)
                        .pushNamed(Routes.attendancePellAndPeltMsEmployeeList);
                    pellAndPeltController.getAttendanceemployeeList();
                  },
                  child: Padding(
                    padding: const EdgeInsets.only(top: 10),
                    child: Card(
                      elevation: 1,
                      child: Padding(
                        padding: const EdgeInsets.all(15),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              'Employee List',
                              style: Theme.of(context).textTheme.titleMedium,
                            ),
                            const Icon(Icons.arrow_forward_rounded)
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
                kHeight10,
                Text('  Available Pell & Pelt',
                    style: Theme.of(context).textTheme.titleMedium),
                kHeight5,
                Expanded(
                  child: Obx(() => pellAndPeltController
                              .availableMsPellAndPeltLoading.value &&
                          (pellAndPeltController.availableMsPellAndPelt.value
                                  .availablePellAndPelt?.isEmpty ??
                              true)
                      ? ShimmerLoader(
                          itemCount: 5,
                          height: 100,
                          width: double.infinity,
                          seprator: kHeight10,
                        )
                      : (pellAndPeltController.availableMsPellAndPelt.value
                                  .availablePellAndPelt?.isEmpty ??
                              true)
                          ? ErrorRefreshIndicator(
                              onRefresh: () {
                                pellAndPeltController.errorCheck.value
                                    ? pellAndPeltController
                                        .getAvailableMsPellAndPelt()
                                    : pellAndPeltController
                                        .getAvailableMsPellAndPelt();
                              },
                              errorMessage:
                                  pellAndPeltController.errorCheck.value
                                      ? 'Try Again'
                                      : 'There is No Availble Pell and Pelt',
                              image: emptyNodata2,
                            )
                          : ListView.separated(
                              physics: const AlwaysScrollableScrollPhysics(),
                              separatorBuilder: (context, index) {
                                return kHeight10;
                              },
                              itemCount: pellAndPeltController
                                      .availableMsPellAndPelt
                                      .value
                                      .availablePellAndPelt
                                      ?.length ??
                                  0,
                              itemBuilder: (context, index) {
                                final availableList = pellAndPeltController
                                    .availableMsPellAndPelt
                                    .value
                                    .availablePellAndPelt?[index];
                                return PellAndPeltOrgCard(
                                    availableList: availableList);
                              },
                            )),
                )
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class PellAndPeltOrgCard extends StatelessWidget {
  const PellAndPeltOrgCard({
    super.key,
    required this.availableList,
    this.onTap,
    this.fromBottomSheet = false,
  });

  final AvailablePellAndPelt? availableList;
  final VoidCallback? onTap;
  final bool? fromBottomSheet;

  @override
  Widget build(BuildContext context) {
    final color = ((availableList?.isDefault ?? false)
        ? kblue
        : ((availableList?.temporayDetails ?? false)
            ? kyellow
            : ((availableList?.requestedDetails ?? false) ? kgreen : null)));
    return InkWell(
      onTap: availableList!.isExpiredMsPellAndPelt()
          ? () => showCustomToast(message: 'You cant accept expired')
          : onTap,
      child: Card(
        elevation: 0,
        child: Container(
          width: 320.w,
          // height: 90.h,
          decoration: BoxDecoration(
              border: Border.all(width: 0.1),
              borderRadius: kBorderRadius10,
              color: availableList!.isExpiredMsPellAndPelt()
                  ? kDarkRed.withOpacity(0.05)
                  : color?.withOpacity(0.1)),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              Padding(
                padding: const EdgeInsets.only(left: 15, top: 10, bottom: 10),
                child: Align(
                  alignment: Alignment.topLeft,
                  child: Row(
                    children: [
                      Expanded(
                        child: Text(
                          availableList?.shift ?? '',
                          style: Theme.of(context).textTheme.displaySmall,
                        ),
                      ),
                      if (availableList?.isDefault ?? false)
                        Container(
                          decoration: BoxDecoration(
                              color: color, borderRadius: kBorderRadius20),
                          padding: const EdgeInsets.symmetric(
                              horizontal: 10, vertical: 5),
                          child: Text(
                            'Default',
                            style: Theme.of(context)
                                .textTheme
                                .displaySmall
                                ?.copyWith(color: kwhite, fontSize: 11),
                          ),
                        ),
                      kWidth10,
                      if (availableList != null)
                        if (availableList!.isExpiredMsPellAndPelt())
                          Container(
                            decoration: BoxDecoration(
                                borderRadius: kBorderRadius20,
                                border: Border.all(color: kDarkRed)),
                            padding: const EdgeInsets.symmetric(
                                horizontal: 10, vertical: 5),
                            child: Text(
                              'Expired',
                              style: Theme.of(context)
                                  .textTheme
                                  .displaySmall
                                  ?.copyWith(color: kDarkRed, fontSize: 11),
                            ),
                          ),
                      adjustWidth(20)
                    ],
                  ),
                ),
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  // kWidth10,
                  Container(
                    height: 35.h,
                    width: 90.w,
                    decoration: BoxDecoration(
                        color: const Color.fromARGB(255, 233, 233, 233),
                        borderRadius: BorderRadius.circular(5)),
                    child: Center(
                        child: Text(
                      availableList?.workMode ?? '',
                      textAlign: TextAlign.center,
                      style: Theme.of(context).textTheme.displaySmall,
                    )),
                  ),
                  // kWidth10,
                  Container(
                    height: 35.h,
                    width: 90.w,
                    decoration: BoxDecoration(
                        color: const Color.fromARGB(255, 233, 233, 233),
                        borderRadius: BorderRadius.circular(5)),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          'Login',
                          style: Theme.of(context)
                              .textTheme
                              .displaySmall
                              ?.copyWith(fontWeight: FontWeight.bold),
                        ),
                        Text(availableList?.loginTime ?? '',
                            style: Theme.of(context).textTheme.displaySmall),
                      ],
                    ),
                  ),
                  // kWidth10,
                  Container(
                    height: 35.h,
                    width: 90.w,
                    decoration: BoxDecoration(
                        color: const Color.fromARGB(255, 233, 233, 233),
                        borderRadius: BorderRadius.circular(5)),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          'Logout',
                          style: Theme.of(context)
                              .textTheme
                              .displaySmall
                              ?.copyWith(fontWeight: FontWeight.bold),
                        ),
                        Text(availableList?.logoutTime ?? '',
                            style: Theme.of(context).textTheme.displaySmall),
                      ],
                    ),
                  ),
                  // kWidth10,
                ],
              ),
              // adjustHieght(15),
              Padding(
                padding: const EdgeInsets.only(
                    left: 15, right: 10, top: 10, bottom: 15),
                child: Align(
                  alignment: Alignment.topLeft,
                  child: Text(
                    availableList?.expectedLocationString ?? '',
                    style: Theme.of(context).textTheme.displaySmall,
                  ),
                ),
              )
            ],
          ),
        ),
      ),
    );
  }
}
