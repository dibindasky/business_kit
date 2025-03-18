import 'package:bizkit/utils/constants/colors.dart';
import 'package:bizkit/utils/constants/constant.dart';
import 'package:bizkit/utils/widgets/event_button.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';

class AttendenceMsPeltAndPellAppbar extends StatefulWidget {
  final String title;
  final bool? fromChangePeltAndPell;
  const AttendenceMsPeltAndPellAppbar(
      {super.key, required this.title, this.fromChangePeltAndPell = false});

  @override
  State<AttendenceMsPeltAndPellAppbar> createState() =>
      _AttendenceMsPeltAndPellAppbarState();
}

class _AttendenceMsPeltAndPellAppbarState
    extends State<AttendenceMsPeltAndPellAppbar> {
  final SearchController controller = SearchController();

  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Row(
          children: [
            GestureDetector(
              onTap: () {
                GoRouter.of(context).pop(context);
              },
              child: CircleAvatar(
                backgroundColor: Theme.of(context).colorScheme.onPrimary,
                child: Icon(
                  Icons.arrow_back_ios_new,
                  size: 18.sp,
                  color: Theme.of(context).colorScheme.onTertiary,
                ),
              ),
            ),
            adjustWidth(20.w),
            Text(
              widget.title,
              style: Theme.of(context).textTheme.displayMedium,
            )
          ],
        ),
        // widget.fromChangePeltAndPell == true
        //     ? kempty
        //     : Row(
        //         children: [
        //           SearchAnchor(
        //             searchController: controller,
        //             isFullScreen: false,
        //             headerTextStyle: Theme.of(context).textTheme.displaySmall,
        //             viewBackgroundColor:
        //                 Theme.of(context).scaffoldBackgroundColor,
        //             textInputAction: TextInputAction.search,
        //             suggestionsBuilder: (context, controller) {
        //               return List<ListTile>.generate(5, (int index) {
        //                 final String item = 'item $index';
        //                 return ListTile(
        //                   title: Text(
        //                     item,
        //                     style: Theme.of(context).textTheme.displaySmall,
        //                   ),
        //                   onTap: () {
        //                     setState(() {
        //                       controller.closeView(item);
        //                     });
        //                   },
        //                 );
        //               });
        //             },
        //             dividerColor: kGreyNormal.withOpacity(0.2),
        //             builder:
        //                 (BuildContext context, SearchController controller) {
        //               return GestureDetector(
        //                 onTap: () {
        //                   controller.openView();
        //                 },
        //                 child: Container(
        //                   width: 40.w,
        //                   height: 40.h,
        //                   decoration: BoxDecoration(
        //                     shape: BoxShape.circle,
        //                     border: Border.all(color: klightgrey),
        //                     color: Theme.of(context).colorScheme.onTertiary,
        //                   ),
        //                   child: const Icon(
        //                     Icons.search,
        //                     size: 22,
        //                   ),
        //                 ),
        //               );
        //             },
        //           ),
        //           adjustWidth(10.w),
        //           GestureDetector(
        //             onTap: () {},
        //             child: Container(
        //               width: 40.w,
        //               height: 40.h,
        //               decoration: BoxDecoration(
        //                 shape: BoxShape.circle,
        //                 border: Border.all(color: klightgrey),
        //                 color: Theme.of(context).colorScheme.onTertiary,
        //               ),
        //               child: PopupMenuButton(
        //                 itemBuilder: (context) {
        //                   return [
        //                     PopupMenuItem(
        //                       child: EventButton(
        //                         text: 'Change PELT',
        //                         textColr: kwhite,
        //                         onTap: () {},
        //                         hieght: 35.h,
        //                         width: double.infinity,
        //                         borderRadius: 5,
        //                         color: const LinearGradient(
        //                           colors: [
        //                             kblack,
        //                             kblack,
        //                           ],
        //                         ),
        //                       ),
        //                     ),
        //                     PopupMenuItem(
        //                       child: EventButton(
        //                         text: 'Select Employee',
        //                         textColr: kwhite,
        //                         onTap: () {},
        //                         hieght: 35.h,
        //                         width: double.infinity,
        //                         borderRadius: 5,
        //                         color: const LinearGradient(
        //                           colors: [
        //                             kblack,
        //                             kblack,
        //                           ],
        //                         ),
        //                       ),
        //                     ),
        //                     PopupMenuItem(
        //                       child: EventButton(
        //                         text: 'Archived',
        //                         borderRadius: 5,
        //                         textColr: kwhite,
        //                         hieght: 35.h,
        //                         onTap: () {},
        //                         width: double.infinity,
        //                         color: const LinearGradient(
        //                           colors: [
        //                             kblack,
        //                             kblack,
        //                           ],
        //                         ),
        //                       ),
        //                     ),
        //                   ];
        //                 },
        //               ),
        //             ),
        //           ),
        //         ],
        //       )
      ],
    );
  }
}
