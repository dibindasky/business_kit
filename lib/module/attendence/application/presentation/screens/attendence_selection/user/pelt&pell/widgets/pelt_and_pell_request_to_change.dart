import 'package:bizkit/module/attendence/application/presentation/screens/attendence_selection/user/pelt&pell/widgets/pelt_and_pell_appbar.dart';
import 'package:bizkit/utils/widgets/event_button.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:iconsax/iconsax.dart';

import '../../../../../../../../../utils/constants/colors.dart';
import '../../../../../../../../../utils/constants/constant.dart';

class AttendencePPRequestToChangeScreen extends StatefulWidget {
  AttendencePPRequestToChangeScreen({super.key});

  @override
  State<AttendencePPRequestToChangeScreen> createState() =>
      _AttendencePPRequestToChangeScreenState();
}

class _AttendencePPRequestToChangeScreenState
    extends State<AttendencePPRequestToChangeScreen> {
  final TextEditingController selectDateTextEditingController =
      TextEditingController();
  String? peltChangeRequest;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 15.0, vertical: 5),
          child: SingleChildScrollView(
            child: Column(
              children: [
                const AttendencePeltAndPellAppbar(
                  title: 'PELT & PELL Request',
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
                          child: Text(
                              peltChangeRequest ?? 'PELT change request',
                              style: Theme.of(context).textTheme.displaySmall),
                        ),
                        items: <String>[
                          'Option 1',
                          'Option 2',
                          'Option 3',
                          'Option 4',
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
                            peltChangeRequest = value;
                          });
                        },
                      ),
                    ),
                  ),
                ),
                adjustHieght(5.h),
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
                adjustHieght(5.h),
                GestureDetector(
                  onTap: () {
                    showDatePicker(
                      context: context,
                      firstDate: DateTime.now(),
                      lastDate: DateTime(2025),
                    );
                    // showModalBottomSheet(
                    //   context: context,
                    //   isScrollControlled: true,
                    //   builder: (BuildContext context) {
                    //     return CalendarBottomSheet(
                    //       datePicker: selectDateTextEditingController,
                    //       onPressed: (p0) {},
                    //     );
                    //   },
                    // );
                  },
                  child: Card(
                    elevation: 0,
                    child: Container(
                      width: 320.w,
                      height: 50.h,
                      decoration: BoxDecoration(
                        borderRadius: kBorderRadius5,
                      ),
                      child: Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 17),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text('Request Date Till',
                                style:
                                    Theme.of(context).textTheme.displaySmall),
                            const Icon(Iconsax.calendar_25),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
                adjustHieght(5.h),
                GestureDetector(
                  onTap: () {
                    showTimePicker(
                        context: context, initialTime: TimeOfDay.now());
                  },
                  child: Card(
                    elevation: 0,
                    child: Container(
                      width: 320.w,
                      height: 50.h,
                      decoration: BoxDecoration(
                        borderRadius: kBorderRadius5,
                      ),
                      child: Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 17),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              'PELT',
                              style: Theme.of(context).textTheme.displaySmall,
                            ),
                            const Icon(Icons.watch_later_rounded),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
                adjustHieght(5.h),
                GestureDetector(
                  onTap: () {},
                  child: Card(
                    elevation: 0,
                    child: Container(
                      width: 320.w,
                      height: 50.h,
                      decoration: BoxDecoration(
                        borderRadius: kBorderRadius5,
                      ),
                      child: Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 17),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text('PELL',
                                style:
                                    Theme.of(context).textTheme.displaySmall),
                            const Icon(Icons.location_on),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
                adjustHieght(5.h),
                Card(
                  elevation: 0,
                  child: Container(
                    width: 320.w,
                    height: 50.h,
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
                          height: 50.h,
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
                adjustHieght(55.h),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: [
                    EventButton(
                      borderRadius: 5,
                      color: neonNewLinearGradient,
                      textColr: kneon,
                      outlineBorder: true,
                      text: 'Cancel',
                      outlineBorderClr: kneon,
                      onTap: () {
                        GoRouter.of(context).pop(context);
                      },
                    ),
                    EventButton(
                      borderRadius: 5,
                      color: neonNewLinearGradient,
                      textColr: kwhite,
                      showGradiant: false,
                      outlineBorder: false,
                      text: 'Request',
                      onTap: () {
                        GoRouter.of(context).pop(context);
                      },
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
