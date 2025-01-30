import 'package:bizkit/module/biz_card/application/controller/navbar/navbar_controller.dart';
import 'package:bizkit/module/biz_card/application/presentation/screens/card_and_connection_tab.dart/card_and_connection_tabs_screen.dart';
import 'package:bizkit/module/biz_card/application/presentation/screens/home/bizcard_home.dart';
import 'package:bizkit/module/biz_card/application/presentation/screens/scan_and_creation/scan_and_create.dart';
import 'package:bizkit/module/module_manager/application/presentation/screen/profile_screen/profile_screen.dart';
import 'package:bizkit/module/module_manager/application/presentation/screen/module/module_selector.dart';
import 'package:bizkit/utils/constants/colors.dart';
import 'package:bizkit/utils/constants/constant.dart';
import 'package:bizkit/utils/show_dialogue/show_exit_dialog.dart';
import 'package:bizkit/utils/widgets/custom_botoom_bar.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class BizCardNavBarScreen extends StatelessWidget {
  BizCardNavBarScreen({super.key});

  final List<Widget> _widgetOptions = [
    ScreenModuleSelector(),
    const BizCardHomeScreen(),
    const BizCardAndConnectionScreen(),
    const BizCardScanAndCreateScreen(),
    const ProfileScreen()
  ];

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<NavbarController>();
    return Obx(
      () => PopScope(
        canPop: false,
        onPopInvoked: (didPop) {
          if (didPop) {
            return;
          } else {
            if (controller.slectedtabIndex.value == 2 ||
                controller.slectedtabIndex.value == 3 ||
                controller.slectedtabIndex.value == 4) {
              controller.changeBottomBar(1);
            } else if (controller.slectedtabIndex.value == 1) {
              controller.changeBottomBar(0);
            } else {
              // Shows an exit confirmation dialog
              showExitDialog(context);
            }
          }
        },
        child: Scaffold(
          body: Stack(
            children: [
              _widgetOptions.elementAt(controller.slectedtabIndex.value),
              Positioned(
                  left: 0,
                  right: 0,
                  bottom: 0,
                  child: CustomBottomBar(
                    selectedColor: kneonDark,
                    unselectedColor: kGreyDark,
                    onTap: (index) {
                      controller.slectedtabIndex.value = index;
                    },
                    selectedIndex: controller.slectedtabIndex.value,
                    imageAssets: [
                      iconModuleSelectorBottomBar,
                      cardIconHomeBottomBar,
                      cardIconcardIcon,
                      iconScannerBottombar,
                      iconAccountBottomBar
                    ],
                    imageSizes: const [23, 25, 25, 25, 30],
                  ))
            ],
          ),
        ),
      ),
    );
  }
}
