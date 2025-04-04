import 'package:animate_do/animate_do.dart';
import 'package:bizkit/module/attendence/application/controller/ticket/ticket_controller.dart';
import 'package:bizkit/utils/animations/custom_shrinking_animation.dart';
import 'package:bizkit/utils/constants/colors.dart';
import 'package:bizkit/utils/constants/constant.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

class ReportCard extends StatelessWidget {
  final Color color;
  final Color textColor;
  final String title1;
  final String? status;
  final String? date;
  final String? name;
  final String? department;
  final bool? read;
  final IconData? icon;
  final Color? iconColor;
  final VoidCallback? onTap;

  const ReportCard({
    super.key,
    required this.color,
    required this.title1,
    this.onTap,
    this.status,
    this.date,
    this.name,
    this.department,
    this.read,
    this.icon,
    this.iconColor,
    required this.textColor,
  });

  @override
  Widget build(BuildContext context) {
    return FadeInRight(
      animate: true,
      child: GestureDetector(
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 8),
          child: Container(
            // margin: const EdgeInsets.all(8),
            // padding: const EdgeInsets.all(10),
            width: 230.w,
            decoration: BoxDecoration(
              color: kwhite,
              border: icon == null ? Border.all(color: kGreyDark) : null,
              borderRadius: BorderRadius.circular(12.0),
              boxShadow: const [
                BoxShadow(
                  color: Colors.black12,
                  blurRadius: 4,
                  spreadRadius: 1,
                ),
              ],
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Expanded(
                  child: Padding(
                    padding:
                        const EdgeInsets.symmetric(vertical: 10, horizontal: 8),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Padding(
                          padding: const EdgeInsets.only(left: 5),
                          child: Text(
                            title1,
                            overflow: TextOverflow.fade,
                            style: Theme.of(context)
                                .textTheme
                                .titleMedium
                                ?.copyWith(
                                    color: textColor,
                                    fontWeight: FontWeight.bold),
                          ),
                        ),
                        if (name == null || name == '') adjustHieght(10.h),
                        if (name != null && name!.isNotEmpty)
                          Padding(
                            padding: const EdgeInsets.only(top: 0, left: 5),
                            child: Text(
                              name!,
                              style: Theme.of(context)
                                  .textTheme
                                  .bodyMedium
                                  ?.copyWith(color: textColor),
                            ),
                          ),
                        if (department != null && department!.isNotEmpty)
                          Padding(
                            padding: const EdgeInsets.only(top: 4, left: 5),
                            child: Text(
                              overflow: TextOverflow.ellipsis,
                              department!,
                              style: Theme.of(context)
                                  .textTheme
                                  .bodySmall
                                  ?.copyWith(color: kGreyDark),
                            ),
                          ),
                        if (date != null && date!.isNotEmpty)
                          Padding(
                            padding: const EdgeInsets.only(top: 4, left: 5),
                            child: Text(
                              date!,
                              style: Theme.of(context)
                                  .textTheme
                                  .bodySmall
                                  ?.copyWith(color: kGreyDark),
                            ),
                          ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(
                  height: 50,
                  child: VerticalDivider(
                    color: kblack,
                    thickness: 1,
                    width: 1,
                  ),
                ),
                SizedBox(
                  // decoration: BoxDecoration(
                  //     // color: kred.withOpacity(.1),
                  //     borderRadius: const BorderRadius.only(
                  //         bottomRight: Radius.circular(12),
                  //         topRight: Radius.circular(12))),
                  width: 30.w,
                  child: RotatedBox(
                    quarterTurns: 1,
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      children: [
                        if (read != null && read != true)
                          Flash(
                            animate: Get.find<TicketController>().fromAdmin
                                ? false
                                : true,
                            infinite: true,
                            child: const Icon(
                              Icons.radio_button_checked_rounded,
                              color: kred,
                            ),
                          ),
                        if (read != null && read != true) adjustWidth(5.w),
                        Text(
                          'Pending',
                          style: Theme.of(context)
                              .textTheme
                              .displaySmall
                              ?.copyWith(color: kred),
                        ),
                      ],
                    ),
                  ),
                )
              ],
            ),
          ),
        ),
      ),
    );
  }
}
