import 'package:bizkit/module/biz_card/application/presentation/screens/card_and_connection_tab.dart/widgets/connection_accept_dialog.dart';
import 'package:bizkit/module/module_manager/application/controller/profile_controller/profile_controller.dart';
import 'package:bizkit/utils/constants/colors.dart';
import 'package:bizkit/utils/widgets/popup_button.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:go_router/go_router.dart';

class EnableLocalDbScreen extends StatelessWidget {
  const EnableLocalDbScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final profileController = Get.find<ProfileController>();
    return Scaffold(
      body: SafeArea(
          child: Column(
        children: [
          Row(
            children: [
            const Padding(
               padding:  EdgeInsets.only(left: 5),
               child:  PopupBackButton(),
             ),
              Text('Enable Local Save Option',style:  Theme.of(context).textTheme.displayMedium),
            ],
          ),
          Obx(() => Padding(
            padding: const EdgeInsets.only(left: 15,right: 15),
            child: Card(
                  elevation: 0,
                  child: Padding(
                    padding:
                        const EdgeInsets.symmetric(horizontal: 5, vertical: 7),
                    child: buildSwitch("Enable BizCard Storage",
                        profileController.isBizCardStorageEnabled.value,
                        (value) {
                      profileController.isBizCardStorageEnabled.value = value;
                      profileController.saveBizCardStoragePreference();
                    }),
                  ),
                ),
          )),
          adjustHieght(3.h),
          Obx(() => Padding(
            padding: const EdgeInsets.only(left: 15,right: 15),
            child: Card(
                  elevation: 0,
                  child: Padding(
                    padding:
                        const EdgeInsets.symmetric(horizontal: 5, vertical: 7),
                    child: buildSwitch("Enable Task Storage",
                        profileController.isTaskStorageEnabled.value, (value) {
                      profileController.isTaskStorageEnabled.value = value;
                      profileController.saveTaskStoragePreference();
                    }),
                  ),
                ),
          )),
        ],
      )),
    );
  }
}
