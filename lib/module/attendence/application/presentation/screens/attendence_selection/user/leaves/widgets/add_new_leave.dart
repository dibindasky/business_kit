import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:iconsax/iconsax.dart';

import '../../../../../../../../../utils/constants/colors.dart';
import '../../../../../../../../../utils/constants/constant.dart';
import 'calender_bottom_sheet.dart';

class AttendenceAddNewLeaveScreen extends StatefulWidget {
  const AttendenceAddNewLeaveScreen({super.key});

  @override
  State<AttendenceAddNewLeaveScreen> createState() =>
      _AttendenceAddNewLeaveScreenState();
}

class _AttendenceAddNewLeaveScreenState
    extends State<AttendenceAddNewLeaveScreen> {
  String? leaveType;
  final TextEditingController selectDateTextEditingController =
      TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 10),
          child: SingleChildScrollView(
            child: Column(
              children: [
                Row(
                  children: [
                    GestureDetector(
                      onTap: () {
                        GoRouter.of(context).pop(context);
                      },
                      child: CircleAvatar(
                        backgroundColor:
                            Theme.of(context).colorScheme.onPrimary,
                        child: Icon(
                          Icons.arrow_back_ios_new,
                          size: 18.sp,
                          color: Theme.of(context).colorScheme.onTertiary,
                        ),
                      ),
                    ),
                    adjustWidth(20.w),
                    Text(
                      'Leave Apply',
                      style: Theme.of(context).textTheme.displayMedium,
                    )
                  ],
                ),
                adjustHieght(15.h),
                Card(
                  elevation: 0,
                  child: Container(
                    width: 320.w,
                    height: 45.h,
                    decoration: BoxDecoration(
                      borderRadius: kBorderRadius5,
                    ),
                    child: DropdownButtonHideUnderline(
                      child: DropdownButton<String>(
                        isExpanded: true,
                        icon: Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 15),
                          child: Icon(
                            Icons.keyboard_arrow_down_rounded,
                            color: Theme.of(context).colorScheme.onSecondary,
                          ),
                        ),
                        hint: Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 17),
                          child: Text(leaveType ?? 'Leave Type',
                              style: Theme.of(context).textTheme.displaySmall),
                        ),
                        items: <String>[
                          'Sick Leave',
                          'Casual Leave',
                          'Paternity Leave',
                          'Late request',
                          'Work form home',
                          'Client visit',
                          'Late login',
                          'Early logout',
                          'Over time',
                        ].map<DropdownMenuItem<String>>((String value) {
                          return DropdownMenuItem<String>(
                            value: value,
                            child: Text(
                              value,
                              style: Theme.of(context).textTheme.displaySmall,
                            ),
                          );
                        }).toList(),
                        onChanged: (String? value) {
                          setState(() {
                            leaveType = value;
                          });
                        },
                      ),
                    ),
                  ),
                ),
                adjustHieght(10.h),
                Card(
                  elevation: 0,
                  child: Container(
                    width: 320.w,
                    height: 100.h,
                    decoration: BoxDecoration(
                      borderRadius: kBorderRadius5,
                    ),
                    child: TextField(
                      expands: true,
                      maxLines: null,
                      minLines: null,
                      style: Theme.of(context).textTheme.displaySmall,
                      onTapOutside: (event) => FocusScope.of(context).unfocus(),
                      decoration: InputDecoration(
                          fillColor: knill,
                          border: InputBorder.none,
                          focusedBorder: InputBorder.none,
                          enabledBorder: InputBorder.none,
                          hintText: 'Reason',
                          hintStyle: Theme.of(context).textTheme.displaySmall),
                    ),
                  ),
                ),
                adjustHieght(10.h),
                Card(
                  elevation: 0,
                  child: Container(
                    width: 320.w,
                    height: 45.h,
                    decoration: BoxDecoration(
                      borderRadius: kBorderRadius5,
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Padding(
                          padding: const EdgeInsets.only(left: 17),
                          child: Text(
                            'Attachments if any',
                            style: Theme.of(context).textTheme.displaySmall,
                          ),
                        ),
                        Container(
                          decoration: const BoxDecoration(
                            color: kblack,
                            borderRadius: BorderRadius.only(
                              topRight: Radius.circular(10),
                              bottomRight: Radius.circular(10),
                            ),
                          ),
                          width: 105.w,
                          height: 55.h,
                          child: Center(
                            child: Text(
                              'Browse',
                              style: Theme.of(context).textTheme.bodySmall,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                adjustHieght(10.h),
                GestureDetector(
                  onTap: () {
                    showModalBottomSheet(
                      context: context,
                      constraints: BoxConstraints(maxHeight: khieght * 0.9),
                      isScrollControlled: true,
                      backgroundColor:
                          Theme.of(context).scaffoldBackgroundColor,
                      builder: (BuildContext context) {
                        return CalendarBottomSheet(
                          datePicker: selectDateTextEditingController,
                          onPressed: (p0) {},
                        );
                      },
                    );
                  },
                  child: Card(
                    elevation: 0,
                    child: Container(
                      width: 320.w,
                      height: 45.h,
                      decoration: BoxDecoration(
                        borderRadius: kBorderRadius5,
                      ),
                      child: Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 17),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              'Date',
                              style: Theme.of(context).textTheme.displaySmall,
                            ),
                            const Icon(Iconsax.calendar_25),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
