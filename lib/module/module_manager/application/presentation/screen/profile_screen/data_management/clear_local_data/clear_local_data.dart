import 'package:bizkit/module/module_manager/application/controller/profile_controller/profile_controller.dart';
import 'package:bizkit/utils/constants/colors.dart';
import 'package:bizkit/utils/widgets/popup_button.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:go_router/go_router.dart';
import 'package:iconsax/iconsax.dart';

import 'package:bizkit/utils/show_dialogue/dailog.dart';

class ClearAllLocalDataScreen extends StatelessWidget {
  const ClearAllLocalDataScreen({super.key});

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
            Text('Clear Local Storage',style:  Theme.of(context).textTheme.displayMedium),
          ],
        ),
          Padding(
            padding: const EdgeInsets.only(left: 15,right: 15),
            child: Card(
              elevation: 0,
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 5, vertical: 7),
                child: Container(
                  padding: const EdgeInsets.only(left: 10),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(15),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text('Clear Bizcard Local Storage',
                          style: Theme.of(context).textTheme.displaySmall),
                      IconButton(
                          onPressed: () {
                            showConfirmationDialog(
                              title: 'Clear Local Data Confirmation',
                              actionButton: 'Yes',
                              heading:
                                  'Are you sure you want to clear all local data for "Bizcard Module"?',
                              context,
                              onPressed: () {
                                profileController
                                    .clearBizcardLocalStorage(context);
                              },
                            );
                          },
                          icon: const Icon(Iconsax.trash))
                    ],
                  ),
                ),
              ),
            ),
          ),
          adjustHieght(3.h),
          Padding(
            padding: const EdgeInsets.only(left: 15,right: 15),
            child: Card(
              elevation: 0,
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 5, vertical: 7),
                child: Container(
                  padding: const EdgeInsets.only(left: 10),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(15),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text('Clear Task Local Storage',
                          style: Theme.of(context).textTheme.displaySmall),
                      IconButton(
                          onPressed: () {
                            showConfirmationDialog(
                              title: 'Clear Local Data Confirmation',
                              actionButton: 'Yes',
                              heading:
                                  'Are you sure you want to clear all local data for the "Task Module"?',
                              context,
                              onPressed: () {
                                profileController
                                    .clearTaskLocalStorage(context);
                              },
                            );
                          },
                          icon: const Icon(Iconsax.trash))
                    ],
                  ),
                ),
              ),
            ),
          ),
        ],
      )),
    );
  }
}
