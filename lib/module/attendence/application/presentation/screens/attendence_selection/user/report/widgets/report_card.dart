import 'package:animate_do/animate_do.dart';
import 'package:bizkit/module/attendence/application/controller/report/report_controller.dart';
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
        child: Container(
          margin: const EdgeInsets.all(8),
          padding: const EdgeInsets.all(10),
          width: 220.w,
          decoration: BoxDecoration(
            color: icon != null ? color : knill,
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
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Padding(
                    padding: const EdgeInsets.only(left: 5),
                    child: Text(
                      title1,
                      style: Theme.of(context).textTheme.titleMedium?.copyWith(
                          color: textColor, fontWeight: FontWeight.bold),
                    ),
                  ),
                  (read != null)
                      ? Padding(
                          padding: const EdgeInsets.only(right: 15),
                          child: (read!)
                              ? const SizedBox()
                              : Flash(
                                  animate:
                                      Get.find<ReportController>().fromAdmin
                                          ? false
                                          : true,
                                  infinite: true,
                                  child: const Icon(
                                    Icons.radio_button_checked_rounded,
                                    color: kgrey,
                                  )),
                        )
                      : const SizedBox()
                ],
              ),
              if (name != null && name!.isNotEmpty)
                Padding(
                  padding: const EdgeInsets.only(top: 4, left: 5),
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
                    department!,
                    style: Theme.of(context)
                        .textTheme
                        .bodySmall
                        ?.copyWith(color: kGreyDark),
                  ),
                ),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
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
                  if (icon != null || status != null)
                    Padding(
                      padding: const EdgeInsets.only(
                        top: 4,
                      ),
                      child: Row(
                        children: [
                          if (status != null)
                            Text(
                              status!,
                              style: Theme.of(context)
                                  .textTheme
                                  .bodySmall
                                  ?.copyWith(color: kDarkRed),
                            ),
                          if (icon != null)
                            Icon(
                              icon,
                              color: iconColor,
                              size: 12,
                            ),
                          if (icon != null && status != null) kWidth5,
                        ],
                      ),
                    ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
