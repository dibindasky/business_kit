import 'package:animate_do/animate_do.dart';
import 'package:bizkit/module/module_manager/application/controller/access/access_controller.dart';
import 'package:bizkit/module/module_manager/application/controller/module_controller.dart';
import 'package:bizkit/module/module_manager/application/presentation/screen/module/account_switch_widget.dart';
import 'package:bizkit/module/module_manager/application/presentation/screen/splash/splash_general.dart';
import 'package:bizkit/utils/constants/colors.dart';
import 'package:bizkit/utils/constants/constant.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class ScreenModuleSelector extends StatelessWidget {
  ScreenModuleSelector({super.key});

  /// modules list
  final List<_ListItemData> listItems = [
    // _ListItemData(
    //     color: neonShadeGradientTopToBottom,
    //     height: 100.h,
    //     // imageUrl: image,
    //     title: 'Biz Card',
    //     subtitle:
    //         'We believe development must be an enjoyable, creative experience to be truly fulfilling',
    //     module: Module.card),
    _ListItemData(
        color: whiteShadeGradient,
        height: 100.h,
        imageUrl: taskLogo,
        title: 'Biz Task',
        subtitle:
            'We believe development must be an enjoyable, creative experience to be truly fulfilling',
        module: Module.task),
    // _ListItemData(
    //     color: blackShadeGradient,
    //     height: 100.h,
    //     // imageUrl: image,
    //     title: 'Biz Time',
    //     subtitle:
    //         'We believe development must be an enjoyable, creative experience to be truly fulfilling',
    //     module: Module.attendance),
    // _ListItemData(
    //     color: yellowShadeGradient,
    //     height: 100.h,
    //     // imageUrl: image,
    //     title: 'Biz Meet',
    //     subtitle:
    //         'We believe development must be an enjoyable, creative experience to be truly fulfilling',
    //     module: Module.meet),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.all(8.h),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const AccountSwitchWidget(),
              kHeight5,
              ListView.separated(
                shrinkWrap: true,
                separatorBuilder: (context, index) => kHeight10,
                itemCount: listItems.length,
                itemBuilder: (context, index) {
                  if (index == 2 && Get.find<AccessController>().isUser()) {
                    return kempty;
                  }
                  return ListItem(item: listItems[index]);
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _ListItemData {
  final Gradient color;
  final double height;
  final String? imageUrl;
  final String title;
  final String subtitle;
  final Module module;

  _ListItemData({
    required this.color,
    required this.height,
    this.imageUrl,
    required this.title,
    required this.subtitle,
    required this.module,
  });
}

class ListItem extends StatelessWidget {
  final _ListItemData item;

  const ListItem({required this.item, super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<ModuleController>();
    // old ui
    // return GestureDetector(
    //   onTap: () {
    //     controller.chooseModule(context, module: item.module);
    //   },
    //   child: Container(
    //     width: (MediaQuery.of(context).size.width) / 3.h,
    //     height: item.height,
    //     margin: EdgeInsets.symmetric(vertical: 1.0.h, horizontal: 1.0.h),
    //     padding: EdgeInsets.all(8.0.h),
    //     decoration: BoxDecoration(
    //       gradient: item.color,
    //       borderRadius: BorderRadius.circular(8.0.h),
    //     ),
    //     child: Column(
    //       mainAxisAlignment: MainAxisAlignment.center,
    //       children: [
    //         Image.network(item.imageUrl, height: 50.h),
    //         SizedBox(height: 8.h),
    //         Text(
    //           item.title,
    //           style: TextStyle(
    //               fontSize: 16.sp,
    //               color: item.color == whiteShadeGradient ? kblack : kwhite),
    //           textAlign: TextAlign.center,
    //         ),
    //         SizedBox(height: 4.h),
    //         Text(
    //           item.subtitle,
    //           style: TextStyle(
    //               fontSize: 9.sp,
    //               color:
    //                   item.color == whiteShadeGradient ? kblack : klightgrey),
    //           textAlign: TextAlign.center,
    //         ),
    //       ],
    //     ),
    //   ),
    // );
    return GestureDetector(
      onTap: () {
        controller.chooseModule(context, module: item.module);
      },

      // old ui
      // child: Container(
      //   width: (MediaQuery.of(context).size.width) / 3.h,
      //   height: item.height,
      //   margin: EdgeInsets.symmetric(vertical: 1.0.h, horizontal: 1.0.h),
      //   padding: EdgeInsets.all(8.0.h),
      //   decoration: BoxDecoration(
      //     gradient: item.color,
      //     borderRadius: BorderRadius.circular(8.0.h),
      //   ),
      //   child: Column(
      //     mainAxisAlignment: MainAxisAlignment.center,
      //     children: [
      //       Image.network(item.imageUrl, height: 50.h),
      //       SizedBox(height: 8.h),
      //       Text(
      //         item.title,
      //         style: TextStyle(
      //             fontSize: 16.sp,
      //             color: item.color == whiteShadeGradient ? kblack : kwhite),
      //         textAlign: TextAlign.center,
      //       ),
      //       SizedBox(height: 4.h),
      //       Text(
      //         item.subtitle,
      //         style: TextStyle(
      //             fontSize: 9.sp,
      //             color:
      //                 item.color == whiteShadeGradient ? kblack : klightgrey),
      //         textAlign: TextAlign.center,
      //       ),
      //     ],
      //   ),
      // ),
      child: FadeInLeft(
        animate: true,
        child: Container(
          height: item.height,
          margin: EdgeInsets.symmetric(horizontal: 10.w, vertical: 0.h),
          decoration: BoxDecoration(
            gradient: item.color,
            borderRadius: BorderRadius.circular(10.0),
          ),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
            child: Center(
              child: ListTile(
                leading: Container(
                  width: 50.0.h,
                  height: 50.0.h,
                  padding: const EdgeInsets.all(10),
                  decoration: BoxDecoration(
                    borderRadius: kBorderRadius10,
                    color: kblack.withOpacity(0.2),
                  ),
                  child: item.imageUrl != null
                      ? Image.asset(item.imageUrl!)
                      : const Icon(Icons.logo_dev, color: Colors.white),
                ),
                // leading: Image.network(item.imageUrl, height: 40.h),
                title: Text(
                  item.title,
                  style: Theme.of(context).textTheme.displaySmall?.copyWith(
                      fontSize: 19,
                      color: item.color == whiteShadeGradient
                          ? kblack
                          : item.color == yellowShadeGradient
                              ? kblack
                              : kwhite),
                ),
                subtitle: Text(
                  item.subtitle,
                  style: Theme.of(context).textTheme.displaySmall?.copyWith(
                      fontSize: 12,
                      color: item.color == whiteShadeGradient
                          ? kblack
                          : item.color == yellowShadeGradient
                              ? kblack
                              : kwhite),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
