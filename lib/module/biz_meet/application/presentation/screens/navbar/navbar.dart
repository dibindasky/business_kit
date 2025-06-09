import 'package:bizkit/module/attendence/application/presentation/screens/attendence_selection/managementside_attendence_selection.dart';
import 'package:bizkit/module/attendence/application/presentation/screens/home/home_screen.dart';
import 'package:bizkit/module/biz_meet/application/controller/navbar/navbar_controller.dart';
import 'package:bizkit/module/biz_meet/application/presentation/screens/calendar/calendart.dart';
import 'package:bizkit/module/biz_meet/application/presentation/screens/home/bizmeet_home_page.dart';
import 'package:bizkit/module/module_manager/application/controller/access/access_controller.dart';
import 'package:bizkit/module/module_manager/application/presentation/screen/module/module_selector.dart';
import 'package:bizkit/module/module_manager/application/presentation/screen/profile_screen/profile_screen.dart';
import 'package:bizkit/utils/constants/colors.dart';
import 'package:bizkit/utils/constants/constant.dart';
import 'package:bizkit/utils/show_dialogue/show_exit_dialog.dart';
import 'package:bizkit/utils/widgets/custom_botoom_bar.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class BizMeetNavBarScreen extends StatefulWidget {
  const BizMeetNavBarScreen({super.key});

  @override
  State<BizMeetNavBarScreen> createState() => _BizMeetNavBarScreenState();
}

class _BizMeetNavBarScreenState extends State<BizMeetNavBarScreen> {
  @override
  Widget build(BuildContext context) {
    final List<Widget> widgetOptions = [
      ScreenModuleSelector(),
      const BizMeetHomePage(),
      const BizMeetCalendarScreen(),
      const ProfileScreen()
    ];

    return GetBuilder<BizMeetNavBarConroller>(
      builder: (controller) {
        return PopScope(
          canPop: false,
          onPopInvoked: (didPop) {
            if (didPop) {
              return;
            }

            if (controller.taskBottomIndex.value == 2 ||
                controller.taskBottomIndex.value == 3) {
              controller.changeBottomIndex(1);
            } else if (controller.taskBottomIndex.value == 1) {
              controller.changeBottomIndex(0);
            } else {
              // Shows an exit confirmation dialog
              showExitDialog(context);
            }
          },
          child: Scaffold(
            body: Obx(
              () => Stack(
                children: [
                  widgetOptions.elementAt(controller.taskBottomIndex.value),
                  Positioned(
                    left: 0,
                    right: 0,
                    bottom: 0,
                    child: CustomBottomBar(
                      selectedColor: kneon,
                      unselectedColor: kGreyDark,
                      onTap: (index) {
                        controller.taskBottomIndex.value = index;
                        if (index == 2) {
                          Get.find<AccessController>().checkAccess();
                        }
                      },
                      selectedIndex: controller.taskBottomIndex.value,
                      imageAssets: [
                        iconModuleSelectorBottomBar,
                        cardIconHomeBottomBar,
                        iconTaskCalenderBottomBar,
                        iconAccountBottomBar
                      ],
                      imageSizes: const [23, 25, 25, 30],
                    ),
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}
