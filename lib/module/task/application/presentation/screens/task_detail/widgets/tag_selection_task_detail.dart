import 'package:animate_do/animate_do.dart';
import 'package:bizkit/module/task/application/controller/task/task_controller.dart';
import 'package:bizkit/module/task/domain/model/task/next_action_date_responce/next_action_date_responce.dart';
import 'package:bizkit/utils/constants/colors.dart';
import 'package:bizkit/utils/constants/constant.dart';
import 'package:bizkit/utils/shimmer/shimmer.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

class TaskDetailTagsSection extends StatelessWidget {
  const TaskDetailTagsSection({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<CreateTaskController>();

    return Card(
      elevation: 0,
      child: Container(
        padding: EdgeInsets.all(10.w),
        width: double.infinity,
        decoration: BoxDecoration(
          borderRadius: kBorderRadius10,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
         adjustHieght(5),
            Text(
              'Tags',
              style: Theme.of(context)
                  .textTheme
                  .displaySmall
                  ?.copyWith(fontSize: 14),
            ),
            adjustHieght(7.h),
            Obx(() {
              if (controller.isLoading.value) {
                return SizedBox(
                  height: 30.h,
                  child: ShimmerLoader(
                    height: 30.h,
                    itemCount: 5,
                    width: 80.w,
                    scrollDirection: Axis.horizontal,
                    seprator: const SizedBox(
                      width: 8,
                    ),
                  ),
                );
              } else if (controller.singleTask.value.tags == null ||
                  controller.singleTask.value.tags!.isEmpty) {
                return Center(
                  child: Text('No Tags Available',
                      style: Theme.of(context)
                          .textTheme
                          .displaySmall
                          ?.copyWith(color: kGreyNormal, fontSize: 11)),
                );
              } else {
                return Wrap(
                    spacing: 8.w,
                    runSpacing: 8.w,
                    children: List.generate(
                      controller.singleTask.value.tags?.length ?? 0,
                      (index) => FadeInUp(
                          from: index * 30,
                          child: TagChip(
                              label: controller.singleTask.value.tags![index])),
                    )

                    // controller.singleTask.value.tags != null
                    //     ? controller.singleTask.value.tags!.map((tag) {
                    //         return FadeInUp(from: index*50,child: TagChip(label: tag));
                    //       }).toList()
                    //     : [],
                    );
              }
            }),
                         adjustHieght(10),
          ],
        ),
      ),
    );
  }
}

class TagChip extends StatelessWidget {
  final String label;

  const TagChip({super.key, required this.label});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.only(left: 8.h, top: 5.h, bottom: 5.h),
      decoration: BoxDecoration(
        // border: Border.all(color: kneon),
        borderRadius: kBorderRadius5,
        color: kblack,
      ),
      child: Row(mainAxisSize: MainAxisSize.min, children: [
        Text(label,
            style: Theme.of(context)
                .textTheme
                .titleSmall
                ?.copyWith(color: kwhite)),
        adjustWidth(10.w),
        // GestureDetector(
        //     onTap: () {
        //       // handle tag deletion
        //     },
        //     child: const Icon(Icons.close, color: neonShade))
      ]),
    );
  }
}

class NextActionChip extends StatelessWidget {
  final NextActionDateResponce? label;

  const NextActionChip({super.key, required this.label});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(8.w),
      decoration: BoxDecoration(
        borderRadius: kBorderRadius5,
        color: kblack,
      ),
      child: Text((label?.date ?? '').trim(),
          style: Theme.of(context)
              .textTheme
              .displaySmall
              ?.copyWith(color: kwhite)),
    );
  }
}
