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
    this.isExpired,
    this.isAdminPendingCard = false,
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
  final bool? isExpired;
  final bool? isAdminPendingCard;

  void _showBufferTimeDialog(BuildContext context) {
    int bufferTime = 10; // Default buffer time in minutes

    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12.0),
          ),
          title: Text(
            'Accept Pell and Pelt',
            style: Theme.of(context).textTheme.displayMedium?.copyWith(
                  fontWeight: FontWeight.w600,
                ),
          ),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                'Please select buffer time (in minutes):',
                style: Theme.of(context).textTheme.displaySmall,
              ),
              kHeight15,
              StatefulBuilder(
                builder: (context, setState) {
                  return Column(
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Container(
                            padding: const EdgeInsets.symmetric(
                                horizontal: 12, vertical: 6),
                            decoration: BoxDecoration(
                              color: kneon.withOpacity(0.1),
                              borderRadius: BorderRadius.circular(8),
                            ),
                            child: Text(
                              '$bufferTime minutes',
                              style: Theme.of(context)
                                  .textTheme
                                  .displaySmall
                                  ?.copyWith(
                                    color: kneon,
                                    fontWeight: FontWeight.w600,
                                  ),
                            ),
                          ),
                        ],
                      ),
                      kHeight15,
                      SliderTheme(
                        data: const SliderThemeData(
                          trackHeight: 4,
                          thumbShape:
                              RoundSliderThumbShape(enabledThumbRadius: 10),
                          overlayShape:
                              RoundSliderOverlayShape(overlayRadius: 20),
                          valueIndicatorShape:
                              PaddleSliderValueIndicatorShape(),
                        ),
                        child: Slider(
                          value: bufferTime.toDouble(),
                          min: 0,
                          max: 60,
                          divisions: 12,
                          activeColor: kneon,
                          inactiveColor: kGrayLight,
                          label: bufferTime.toString(),
                          onChanged: (double value) {
                            setState(() {
                              bufferTime = value.round();
                            });
                          },
                        ),
                      ),
                    ],
                  );
                },
              ),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () {
                GoRouter.of(context).pop();
              },
              child: Text(
                'Cancel',
                style: Theme.of(context).textTheme.displaySmall?.copyWith(
                      color: Colors.grey[700],
                    ),
              ),
            ),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: kneon,
                foregroundColor: kwhite,
                elevation: 0,
                padding:
                    const EdgeInsets.symmetric(horizontal: 24, vertical: 10),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
              ),
              onPressed: () {
                GoRouter.of(context).pop(false);
                pellAndPeltController?.pendingReqAcceptOrReject(
                  pellAndPeltAcceptOrReject: PellAndPeltAcceptOrReject(
                    bufferTime: bufferTime.toString(),
                    status: 'accepted',
                    requestId: pellAndPeltId,
                  ),
                );
              },
              child: Text(
                'Accept',
                style: Theme.of(context).textTheme.bodySmall?.copyWith(
                      color: kwhite,
                      fontWeight: FontWeight.w600,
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
    return Obx(() {
      return SizedBox(
        width: 260.h,
        child: Card(
          elevation: 2,
          shadowColor: Colors.black12,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
            side: BorderSide(
              color: isPending == true
                  ? kneon.withOpacity(0.3)
                  : Colors.transparent,
              width: 1,
            ),
          ),
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                // Header section with work mode if available
                if (workMode != null) ...[
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    children: [
                      Container(
                        padding: const EdgeInsets.symmetric(
                            vertical: 6, horizontal: 12),
                        decoration: BoxDecoration(
                          color: kneon.withOpacity(0.1),
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            const Icon(
                              Icons.badge_outlined,
                              size: 16,
                              color: kneon,
                            ),
                            const SizedBox(width: 6),
                            Text(
                              workMode!,
                              style: Theme.of(context)
                                  .textTheme
                                  .displaySmall
                                  ?.copyWith(
                                    color: kneon,
                                    fontWeight: FontWeight.w600,
                                  ),
                            ),
                          ],
                        ),
                      ),
                      if (isExpired == true && isAdminPendingCard == false || accessController.accessToPellAndPeltManagementApprovalOrRejection.isFalse && isAdminPendingCard==true)
                        Container(
                          padding: const EdgeInsets.symmetric(
                              vertical: 6, horizontal: 12),
                          decoration: BoxDecoration(
                           border: Border.all(color: kDarkRed),
                            borderRadius: BorderRadius.circular(20),
                          ),
                          child: Text(
                            'Expired',
                            style: Theme.of(context)
                                .textTheme
                                .displaySmall
                                ?.copyWith(
                                  color: kDarkRed ,
                                  fontWeight: FontWeight.w600,
                                ),
                          ),
                        ),
                    ],
                  ),
                  const SizedBox(height: 16),
                ],

                // Time details section
                Container(
                  decoration: BoxDecoration(
                    color: Colors.grey[50],
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      _buildDetailRow(
                        context,
                        icon: Icons.login_outlined,
                        title: 'Login',
                        value: loginTime ?? '-',
                        showDivider: true,
                      ),
                      _buildDetailRow(
                        context,
                        icon: Icons.logout_outlined,
                        title: 'Logout',
                        value: logoutTime ?? '-',
                        showDivider: true,
                      ),
                      _buildDetailRow(
                        context,
                        icon: Icons.date_range,
                        title: 'From',
                        value: fromDate ?? 'Default',
                        showDivider: true,
                      ),
                      _buildDetailRow(
                        context,
                        icon: Icons.date_range_outlined,
                        title: 'To',
                        value: toDate ?? 'Default',
                        showDivider: false,
                      ),
                    ],
                  ),
                ),

                // Action buttons for pending requests
                if (accessController.accessToPellAndPeltManagementApprovalOrRejection.isTrue && isPending == true) ...[
                  adjustHieght(20),
                  pellAndPeltController!.acceptOrRejectListLoading
                          .contains(pellAndPeltId)
                      ? const SizedBox(
                          height: 40,
                          width: 40,
                          child: LoadingAnimation(),
                        )
                      : isAdminPendingCard==true && isExpired == true
                          ? SizedBox(
                              width: double.infinity,
                              child: OutlinedButton(
                                onPressed: () {},
                                style: OutlinedButton.styleFrom(
                                  side: BorderSide(color: Colors.red[400]!),
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(8),
                                  ),
                                  padding:
                                      const EdgeInsets.symmetric(vertical: 12),
                                ),
                                child: Text(
                                  "Expired",
                                  style: Theme.of(context)
                                      .textTheme
                                      .displaySmall
                                      ?.copyWith(
                                        color: Colors.red[400],
                                        fontWeight: FontWeight.w500,
                                      ),
                                ),
                              ),
                            )
                          : Row(
                              children: [
                                Expanded(
                                  child: OutlinedButton(
                                    onPressed: () {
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
                                              requestId: pellAndPeltId,
                                            ),
                                          );
                                        },
                                      );
                                    },
                                    style: OutlinedButton.styleFrom(
                                      side: BorderSide(color: Colors.red[400]!),
                                      shape: RoundedRectangleBorder(
                                        borderRadius: BorderRadius.circular(8),
                                      ),
                                      padding: const EdgeInsets.symmetric(
                                          vertical: 12),
                                    ),
                                    child: Text(
                                      "Reject",
                                      style: Theme.of(context)
                                          .textTheme
                                          .displaySmall
                                          ?.copyWith(
                                            color: Colors.red[400],
                                            fontWeight: FontWeight.w500,
                                          ),
                                    ),
                                  ),
                                ),
                                kWidth20,
                                Expanded(
                                  child: ElevatedButton(
                                    onPressed: () {
                                      _showBufferTimeDialog(context);
                                    },
                                    style: ElevatedButton.styleFrom(
                                      backgroundColor: kneon,
                                      foregroundColor: kwhite,
                                      elevation: 0,
                                      shape: RoundedRectangleBorder(
                                        borderRadius: BorderRadius.circular(8),
                                      ),
                                      padding: const EdgeInsets.symmetric(
                                          vertical: 12),
                                    ),
                                    child: Text(
                                      "Accept",
                                      style: Theme.of(context)
                                          .textTheme
                                          .displaySmall
                                          ?.copyWith(
                                            color: kwhite,
                                            fontWeight: FontWeight.w500,
                                          ),
                                    ),
                                  ),
                                ),
                              ],
                            ),
                ],
              ],
            ),
          ),
        ),
      );
    });
  }

  Widget _buildDetailRow(
    BuildContext context, {
    required IconData icon,
    required String title,
    required String value,
    required bool showDivider,
  }) {
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 12),
          child: Row(
            children: [
              Icon(
                icon,
                color: kneon,
                size: 18,
              ),
              const SizedBox(width: 12),
              Expanded(
                flex: 2,
                child: Text(
                  title,
                  style: Theme.of(context).textTheme.displaySmall?.copyWith(
                        color: Colors.grey[700],
                      ),
                ),
              ),
              Expanded(
                flex: 3,
                child: Text(
                  value,
                  style: Theme.of(context).textTheme.displaySmall?.copyWith(
                        fontWeight: FontWeight.w500,
                      ),
                  textAlign: TextAlign.end,
                ),
              ),
            ],
          ),
        ),
        if (showDivider)
          Divider(
            height: 1,
            thickness: 1,
            color: Colors.grey[200],
            indent: 12,
            endIndent: 12,
          ),
      ],
    );
  }
}
