import 'package:bizkit/module/attendence/application/presentation/screens/attendence_selection/user/leaves/widgets/calender_bottom_sheet.dart';
import 'package:bizkit/utils/constants/colors.dart';
import 'package:bizkit/utils/constants/constant.dart';
import 'package:bizkit/utils/widgets/event_button.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:iconsax/iconsax.dart';

class AttendenceMsAddNewHolidayScreen extends StatefulWidget {
  const AttendenceMsAddNewHolidayScreen({super.key});

  @override
  State<AttendenceMsAddNewHolidayScreen> createState() =>
      _AttendenceMsAddNewHolidayScreenState();
}

class _AttendenceMsAddNewHolidayScreenState
    extends State<AttendenceMsAddNewHolidayScreen> {
  String? selectDepartment;
  String? selectEmployees;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
          child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 10),
        child: Column(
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
                  'Holiday',
                  style: Theme.of(context).textTheme.displayMedium,
                ),
              ],
            ),
            adjustHieght(15.h),
            GestureDetector(
              onTap: () {},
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
                        Text('Date',
                            style: Theme.of(context).textTheme.displaySmall),
                        const Icon(Iconsax.calendar_25),
                      ],
                    ),
                  ),
                ),
              ),
            ),
            adjustHieght(10),
            Card(
              elevation: 0,
              child: SizedBox(
                width: 320.w,
                height: 45.h,
                child: DropdownButtonHideUnderline(
                  child: DropdownButton<String>(
                    isExpanded: true,
                    icon: const Padding(
                      padding: EdgeInsets.symmetric(horizontal: 15),
                      child: Icon(
                        Icons.keyboard_arrow_down_rounded,
                        color: kblack,
                      ),
                    ),
                    hint: Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 17),
                      child: Text(
                        selectDepartment ?? 'Department',
                        style: Theme.of(context).textTheme.displaySmall,
                      ),
                    ),
                    items: <String>[
                      'Hr',
                      'Development',
                      'Test',
                      'Other',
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
                        selectDepartment = value;
                      });
                    },
                  ),
                ),
              ),
            ),
            adjustHieght(10),
            Card(
              elevation: 0,
              child: SizedBox(
                width: 320.w,
                height: 45.h,
                child: DropdownButtonHideUnderline(
                  child: DropdownButton<String>(
                    isExpanded: true,
                    icon: const Padding(
                      padding: EdgeInsets.symmetric(horizontal: 15),
                      child: Icon(
                        Icons.keyboard_arrow_down_rounded,
                        color: kblack,
                      ),
                    ),
                    hint: Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 17),
                      child: Text(
                        selectEmployees ?? 'Select Employees',
                        style: Theme.of(context).textTheme.displaySmall,
                      ),
                    ),
                    items: <String>[
                      'Alice Johnson',
                      'Bob Smith',
                      'Charlie Brown',
                      'Diana Prince',
                      'Ethan Hunt',
                      'Fiona Clarke',
                      'George Miller',
                      'Hannah Lee',
                      'Ivy Taylor',
                      'Jack Wilson',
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
                        selectEmployees = value;
                      });
                    },
                  ),
                ),
              ),
            ),
            adjustHieght(10),
            Card(
              elevation: 0,
              child: Container(
                width: 320.w,
                height: 130.h,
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
                      hintText: 'Reason for holiday',
                      hintStyle: Theme.of(context).textTheme.displaySmall),
                ),
              ),
            ),
            adjustHieght(30),
            EventButton(
              text: 'Add Holiday',
              textColr: kwhite,
              onTap: () {
                GoRouter.of(context).pop();
              },
              width: 320.w,
              color: neonNewLinearGradient,
            )
          ],
        ),
      )),
    );
  }
}
