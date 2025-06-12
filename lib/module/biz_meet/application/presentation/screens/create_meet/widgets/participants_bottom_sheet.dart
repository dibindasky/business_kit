import 'package:animate_do/animate_do.dart';
import 'package:bizkit/utils/constants/colors.dart';
import 'package:bizkit/utils/constants/constant.dart';
import 'package:bizkit/utils/widgets/event_button.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get_state_manager/src/rx_flutter/rx_obx_widget.dart';
import 'package:go_router/go_router.dart';

class ParticipantsBottomSheet extends StatelessWidget {
  const ParticipantsBottomSheet({super.key});

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Padding(
          padding: EdgeInsets.symmetric(horizontal: 15.w),
          child: Column(crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              kHeight20,
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text('Add Participants',
                      style: Theme.of(context)
                          .textTheme
                          .displaySmall
                          ?.copyWith(fontSize: 14)),
                  GestureDetector(
                    onTap: () {
                      GoRouter.of(context).pop();
                    },
                    child: const CircleAvatar(
                      radius: 18,
                      backgroundColor: kblack,
                      child: Icon(
                        Icons.close,
                        color: kwhite,
                        size: 17,
                      ),
                    ),
                  )
                ],
              ),
              kHeight10,
              Divider(),
              kHeight10,
              Column(
                  children: List.generate(
                      3,
                      (index) => Text(
                            "user ${index.toString()}",
                            style: Theme.of(context).textTheme.titleMedium,
                          )))
            ],
          ),
        ),
        Positioned(
          bottom: 10.h,
          left: 20.w,
          right: 20.w,
          child: FadeInUp(
            animate: true,
            child: EventButton(
              text: 'Continue',
              onTap: () {
                GoRouter.of(context).pop();
              },
              textColr: kwhite,
              color: yellowGradient,
              borderRadius: 10,
              textStyle: Theme.of(context)
                  .textTheme
                  .bodySmall
                  ?.copyWith(fontSize: 13.sp),
              width: 300.w,
            ),
          ),
        ),
      ],
    );
  }
}
