import 'package:bizkit/utils/constants/colors.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:go_router/go_router.dart';
import 'package:bizkit/core/routes/routes.dart';
import 'package:bizkit/module/biz_card/application/controller/card/business_details.dart';
import 'package:bizkit/module/biz_card/application/controller/card/create_controller.dart';
import 'package:bizkit/module/biz_card/application/controller/card/personal_details.dart';
import 'package:bizkit/utils/constants/constant.dart';

class BizcardDetailEditButton extends StatelessWidget {
  const BizcardDetailEditButton({super.key});

  @override
  Widget build(BuildContext context) {
    final cardController = Get.find<CardController>();

    return Obx(() {
      double maxWidth =
          MediaQuery.of(context).size.width - 50; // Adjusted for margins
      int completionLevel =
          cardController.bizcardDetail.value.completionLevel ?? 10;
      double progressWidth = maxWidth *
          (completionLevel / 100); // Ensure correct width calculation

      return Column(
        children: [
          kHeight30,
          GestureDetector(
            onTap: () {
              if (cardController.isLoading.value) return;

              GoRouter.of(context).pushNamed(Routes.cardUpdating);
              Get.find<PersonalDetailsController>()
                  .getPersonalDetails(cardController.bizcardDetail.value);
              Get.find<BusinesDetailsController>()
                  .getBusinessDetails(cardController.bizcardDetail.value);
            },
            child: Stack(
              children: [
                // Background bar
                Container(
                  margin: const EdgeInsets.symmetric(horizontal: 25),
                  width: double.infinity,
                  height: 40,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(25),
                    color: Theme.of(context)
                        .colorScheme
                        .secondary
                        .withOpacity(0.2),
                  ),
                ),
                // Animated progress bar
                AnimatedContainer(
                  duration: const Duration(milliseconds: 500),
                  curve: Curves.easeInOut,
                  margin: const EdgeInsets.symmetric(horizontal: 25),
                  width: progressWidth, // Dynamically update width
                  height: 40,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(25),
                    color: Theme.of(context).colorScheme.primary,
                  ),
                ),
                // Animated text
                Positioned.fill(
                  child: Center(
                    child: AnimatedOpacity(
                      duration: const Duration(milliseconds: 300),
                      opacity: 1.0,
                      child: Text(
                        completionLevel == 100
                            ? 'Manage Card'
                            : '$completionLevel% Completed',
                        style: Theme.of(context)
                            .textTheme
                            .displaySmall
                            ?.copyWith(
                                color:
                                    completionLevel == 100 ? kwhite : kblack),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      );
    });
  }
}
