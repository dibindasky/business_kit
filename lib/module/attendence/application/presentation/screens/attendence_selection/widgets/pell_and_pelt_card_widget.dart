import 'package:bizkit/module/attendence/application/controller/pelt_and_pell/pelt_and_pell_controller.dart';
import 'package:bizkit/module/attendence/domain/model/pelt_and_pell/pell_and_pelt_accept_or_reject/pell_and_pelt_accept_or_reject/pell_and_pelt_accept_or_reject.dart';
import 'package:bizkit/module/module_manager/application/controller/access/access_controller.dart';
import 'package:bizkit/utils/constants/colors.dart';
import 'package:bizkit/utils/constants/constant.dart';
import 'package:bizkit/utils/loading_indicator/loading_animation.dart';
import 'package:bizkit/utils/show_dialogue/dailog.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:go_router/go_router.dart';

class PellAndPeltCard extends StatelessWidget {
  const PellAndPeltCard({
    super.key,
    this.loginTime,
    this.logoutTime,
    this.fromDate,
    this.toDate,
    this.isPending = false,
    this.pellAndPeltController,
    this.pellAndPeltId,
    this.isDefault = false,
    this.workMode,
  });
  final String? loginTime;
  final String? logoutTime;
  final String? fromDate;
  final String? workMode;
  final String? toDate;
  final bool? isPending;
  final PeltAndPellController? pellAndPeltController;
  final String? pellAndPeltId;
  final bool? isDefault;

  void _showBufferTimeDialog(BuildContext context) {
    int bufferTime = 10; // Default buffer time in minutes

    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: Text('Accept Pell and Pelt',
              style: Theme.of(context).textTheme.displayMedium),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text('Please select buffer time (in minutes):',
                  style: Theme.of(context).textTheme.displaySmall),
              kHeight15,
              StatefulBuilder(
                builder: (context, setState) {
                  return Column(
                    children: [
                      Text('$bufferTime minutes',
                          style: Theme.of(context).textTheme.displaySmall),
                      kHeight15,
                      Slider(
                        value: bufferTime.toDouble(),
                        min: 0,
                        max: 60,
                        divisions: 12,
                        activeColor: kneon,
                        label: bufferTime.toString(),
                        onChanged: (double value) {
                          setState(() {
                            bufferTime = value.round();
                          });
                        },
                      ),
                    ],
                  );
                },
              ),
            ],
          ),
          actions: [
            OutlinedButton(
              style: OutlinedButton.styleFrom(
                  side: const BorderSide(color: kneon),
                  backgroundColor: knill,
                  overlayColor: knill

                  // padding: const EdgeInsets.symmetric(horizontal: 40),
                  ),
              onPressed: () {
                GoRouter.of(context).pop();
              },
              child: Text(
                'Cancel',
                style: Theme.of(context)
                    .textTheme
                    .displaySmall
                    ?.copyWith(color: kneon),
              ),
            ),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                  backgroundColor: Theme.of(context).colorScheme.primary,
                  overlayColor: knill
                  // padding: const EdgeInsets.symmetric(horizontal: 40),
                  ),
              onPressed: () {
                GoRouter.of(context).pop(false);
                pellAndPeltController?.pendingReqAcceptOrReject(
                    pellAndPeltAcceptOrReject: PellAndPeltAcceptOrReject(
                        bufferTime: bufferTime.toString(),
                        status: 'accepted',
                        requestId: pellAndPeltId));
              },
              child: FittedBox(
                fit: BoxFit.scaleDown,
                child: Text(
                  'Accept',
                  style: Theme.of(context).textTheme.bodySmall,
                ),
              ),
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final AccessController accessController = Get.find<AccessController>();
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 5),
      width: 260.h,
      child: Card(
        elevation: 1,
        child: Padding(
          padding: const EdgeInsets.only(left: 20, right: 20),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              if (workMode != null)
                pellAndPeltCardDetails(context,
                    icon: Icons.login_outlined,
                    title: 'Work Mode',
                    time: workMode ?? ''),
              if (workMode != null) kHeight15,
              pellAndPeltCardDetails(context,
                  icon: Icons.login_outlined,
                  title: 'Login',
                  time: loginTime ?? ''),
              kHeight15,
              pellAndPeltCardDetails(context,
                  icon: Icons.logout_outlined,
                  title: 'Logout',
                  time: logoutTime ?? ''),
              kHeight15,
              pellAndPeltCardDetails(context,
                  icon: Icons.date_range,
                  title: 'From Date',
                  time: fromDate ?? 'Default'),
              kHeight15,
              pellAndPeltCardDetails(context,
                  icon: Icons.date_range_outlined,
                  title: 'To Date',
                  time: toDate ?? 'Default'),
              if (accessController
                  .accessToPellAndPeltManagementApprovalOrRejection.isTrue)
                kHeight15,
              if (accessController
                  .accessToPellAndPeltManagementApprovalOrRejection.isTrue)
                isPending == true
                    ? Obx(() => pellAndPeltController!.acceptOrRejectListLoading
                            .contains(pellAndPeltId)
                        ? const Padding(
                            padding: EdgeInsets.all(10),
                            child: SizedBox(
                                height: 50,
                                width: 50,
                                child: LoadingAnimation()),
                          )
                        : Column(
                            children: [
                              kHeight5,
                              Row(
                                children: [
                                  Expanded(
                                    child: GestureDetector(
                                      onTap: () {
                                        showConfirmationDialog(
                                          title: 'Reject Pell And Pelt',
                                          actionButton: 'Reject',
                                          heading:
                                              'Are you sure you want to Reject this Pell and Pelt',
                                          context,
                                          onPressed: () {
                                            pellAndPeltController
                                                ?.pendingReqAcceptOrReject(
                                                    pellAndPeltAcceptOrReject:
                                                        PellAndPeltAcceptOrReject(
                                                            status: 'rejected',
                                                            bufferTime: '10',
                                                            requestId:
                                                                pellAndPeltId));
                                          },
                                        );
                                      },
                                      child: Container(
                                        decoration: BoxDecoration(
                                            borderRadius:
                                                BorderRadius.circular(5),
                                            border: Border.all(color: kneon)),
                                        child: Padding(
                                          padding: const EdgeInsets.only(
                                              left: 10,
                                              right: 10,
                                              top: 5,
                                              bottom: 5),
                                          child: Center(
                                            child: Text(
                                              "Reject",
                                              style: Theme.of(context)
                                                  .textTheme
                                                  .displaySmall
                                                  ?.copyWith(color: kblack),
                                            ),
                                          ),
                                        ),
                                      ),
                                    ),
                                  ),
                                  kWidth20,
                                  Expanded(
                                    child: GestureDetector(
                                      onTap: () {
                                        _showBufferTimeDialog(context);
                                      },
                                      child: Container(
                                        decoration: BoxDecoration(
                                            borderRadius:
                                                BorderRadius.circular(5),
                                            border:
                                                Border.all(color: kGreyNormal),
                                            color: kneon),
                                        child: Padding(
                                          padding: const EdgeInsets.only(
                                              left: 10,
                                              right: 10,
                                              top: 5,
                                              bottom: 5),
                                          child: Center(
                                            child: Text(
                                              "Accept",
                                              style: Theme.of(context)
                                                  .textTheme
                                                  .displaySmall
                                                  ?.copyWith(color: kwhite),
                                            ),
                                          ),
                                        ),
                                      ),
                                    ),
                                  )
                                ],
                              )
                            ],
                          ))
                    : const SizedBox(),
            ],
          ),
        ),
      ),
    );
  }

  Container pellAndPeltCardDetails(BuildContext context,
      {required IconData icon, required String title, required String time}) {
    return Container(
      width: 300,
      decoration: BoxDecoration(
          border: Border.all(color: kGrayLight),
          borderRadius: BorderRadius.circular(5)),
      child: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Row(
          children: [
            Expanded(
              child: SizedBox(
                child: Row(
                  children: [
                    kWidth10,
                    Icon(
                      icon,
                      color: kneon,
                      size: 17,
                    ),
                    kWidth10,
                    Text(title, style: Theme.of(context).textTheme.displaySmall)
                  ],
                ),
              ),
            ),
            Container(
              height: 15,
              width: 1.5,
              color: kneonShade,
            ),
            Expanded(
                child: Center(
                    child: Text(time,
                        style: Theme.of(context).textTheme.displaySmall)))
          ],
        ),
      ),
    );
  }
}
