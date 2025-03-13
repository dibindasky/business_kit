import 'package:bizkit/module/attendence/application/controller/navabar/navabar_controller.dart';
import 'package:bizkit/module/attendence/application/presentation/screens/attendence_selection/managementside_attendence_selection.dart';
import 'package:bizkit/module/attendence/application/presentation/screens/home/home_screen.dart';
import 'package:bizkit/module/module_manager/application/controller/access/access_controller.dart';
import 'package:bizkit/module/module_manager/application/presentation/screen/module/module_selector.dart';
import 'package:bizkit/module/module_manager/application/presentation/screen/profile_screen/profile_screen.dart';
import 'package:bizkit/utils/constants/colors.dart';
import 'package:bizkit/utils/constants/constant.dart';
import 'package:bizkit/utils/show_dialogue/show_exit_dialog.dart';
import 'package:bizkit/utils/widgets/custom_botoom_bar.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class AttendenceNavbarModuleScreen extends StatefulWidget {
  const AttendenceNavbarModuleScreen({super.key});

  @override
  State<AttendenceNavbarModuleScreen> createState() =>
      _AttendenceNavbarModuleScreenState();
}

class _AttendenceNavbarModuleScreenState
    extends State<AttendenceNavbarModuleScreen> {
  // @override
  // Widget build(BuildContext context) {
  //   final controller = Get.find<AttendenceNavBarConroller>();
  //   int selectedIndex = controller.taskBottomIndex.value;

  //   return Scaffold(
  //     body: IndexedStack(
  //       index: selectedIndex,
  //       children: [
  //         ScreenModuleSelector(),
  //         Navigator(
  //           key: Get.nestedKey(21),
  //           initialRoute: Routes.attendenceHome,
  //           onGenerateRoute: RouteGenerator().onGenerateRoute,
  //         ),
  //         Navigator(
  //           key: Get.nestedKey(22),
  //           initialRoute: Routes.attendenceSelectionManagementSide,
  //           onGenerateRoute: RouteGenerator().onGenerateRoute,
  //         ),
  //         const ScreenTaskProfile(),
  //       ],
  //     ),
  //     bottomNavigationBar: ClipPath(
  //       clipper: CurvedTopClipper(),
  //       child: Material(
  //         elevation: 5,
  //         shadowColor: kblack,
  //         borderRadius: BorderRadius.only(
  //           topLeft: Radius.circular(40.w),
  //           topRight: Radius.circular(40.w),
  //         ),
  //         child: BottomBarBubble(
  //           color: neonShade,
  //           height: 60.h,
  //           backgroundColor: lightColr,
  //           selectedIndex: selectedIndex,
  //           items: [
  //             BottomBarItem(
  //               iconBuilder: (color) => CircleAvatar(
  //                 backgroundColor: kblack,
  //                 child: Image.asset(
  //                   iconModuleSelectorBottomBar,
  //                   fit: BoxFit.cover,
  //                   color: selectedIndex == 0 ? neonShade : color,
  //                   height: selectedIndex == 0 ? 40.w : 40.w,
  //                   width: selectedIndex == 0 ? 40.w : 40.w,
  //                 ),
  //               ),
  //             ),
  //             BottomBarItem(
  //               iconBuilder: (color) => Image.asset(
  //                 cardIconHomeBottomBar,
  //                 fit: BoxFit.cover,
  //                 color: selectedIndex == 1 ? neonShade : color,
  //                 height: selectedIndex == 1 ? 32.w : 28.w,
  //                 width: selectedIndex == 1 ? 32.w : 28.w,
  //               ),
  //             ),
  //             BottomBarItem(
  //               iconBuilder: (color) => Image.asset(
  //                 iconTaskCalenderBottomBar,
  //                 fit: BoxFit.cover,
  //                 color: selectedIndex == 2 ? neonShade : color,
  //                 height: selectedIndex == 2 ? 27.w : 22.w,
  //                 width: selectedIndex == 2 ? 27.w : 22.w,
  //               ),
  //             ),
  //             BottomBarItem(
  //               iconBuilder: (color) => Image.asset(
  //                 iconAccountBottomBar,
  //                 fit: BoxFit.cover,
  //                 color: selectedIndex == 3 ? neonShade : color,
  //                 height: selectedIndex == 3 ? 32.w : 26.w,
  //                 width: selectedIndex == 3 ? 32.w : 26.w,
  //               ),
  //             ),
  //           ],
  //           onSelect: (index) {
  //             setState(() {
  //               selectedIndex = index;
  //             });
  //             controller.changeBottomIndex(index);
  //           },
  //         ),
  //       ),
  //     ),
  //   );
  // }

  @override
  Widget build(BuildContext context) {
    final List<Widget> widgetOptions = [
      ScreenModuleSelector(),
      const AttendenceHomeScreen(),
      const AttendenceSelectionManagementSide(),
      const ProfileScreen()
    ];

    return GetBuilder<AttendenceNavBarConroller>(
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
