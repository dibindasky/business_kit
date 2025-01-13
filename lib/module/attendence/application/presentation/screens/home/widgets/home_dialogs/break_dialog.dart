import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../../../../../utils/constants/colors.dart';
import '../../../../../../../../utils/constants/constant.dart';
import '../../../../../../../../utils/widgets/event_button.dart';

class ShowBreakDialog extends StatefulWidget {
  const ShowBreakDialog({super.key});

  @override
  ShowBreakDialogSate createState() => ShowBreakDialogSate();
}

class ShowBreakDialogSate extends State<ShowBreakDialog> {
  String? _selectedModeOfWork;

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            'What kind of break ?',
            style: Theme.of(context)
                .textTheme
                .displaySmall
                ?.copyWith(fontSize: 14.sp),
          ),
          GestureDetector(
            onTap: () {
              Navigator.of(context).pop();
            },
            child: const CircleAvatar(
              radius: 20,
              backgroundColor: kblack,
              child: Icon(
                Icons.close,
                size: 18,
                color: kwhite,
              ),
            ),
          )
        ],
      ),
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(20),
      ),
      content: SizedBox(
        width: 320.w,
        height: 330.h,
        child: Column(
          mainAxisSize: MainAxisSize.max,
          children: [
            Stack(
              children: [
                Column(
                  children: [
                    Image.asset(
                      takeBreakDialogimg,
                      width: 210,
                      height: 240,
                      fit: BoxFit.cover,
                    ),
                    adjustHieght(13.h),
                    Card(
                      elevation: 0,
                      child: Container(
                        width: 290.w,
                        height: 40.h,
                        decoration: BoxDecoration(
                          // color: lightColr,
                          borderRadius: kBorderRadius5,
                        ),
                        child: DropdownButtonHideUnderline(
                          child: DropdownButton<String>(
                            isExpanded: true,
                            icon: const Padding(
                              padding: EdgeInsets.only(right: 5),
                              child: Icon(
                                Icons.arrow_drop_down,
                                color: kblack,
                              ),
                            ),
                            hint: Padding(
                              padding:
                                  const EdgeInsets.symmetric(horizontal: 16),
                              child: Text(
                                _selectedModeOfWork ?? 'What kind of break ?',
                                style: Theme.of(context).textTheme.displaySmall,
                              ),
                            ),
                            items: <String>[
                              'Coffee break at 10:00 AM.',
                              'Lunch break is from 1:00 PM',
                              'Coffee break at 4:00 PM.',
                              'Other'
                            ].map<DropdownMenuItem<String>>((String value) {
                              return DropdownMenuItem<String>(
                                value: value,
                                child: Text(
                                  value,
                                  style:
                                      Theme.of(context).textTheme.displaySmall,
                                ),
                              );
                            }).toList(),
                            onChanged: (String? value) {
                              setState(() {
                                _selectedModeOfWork = value;

                                Future.delayed(
                                  const Duration(seconds: 1),
                                  () {},
                                );
                              });
                            },
                          ),
                        ),
                      ),
                    ),
                    adjustHieght(16.h),
                    EventButton(
                      color: const LinearGradient(
                        colors: [kblack, kblack],
                      ),
                      text: 'Apply',
                      textColr: kwhite,
                      onTap: () {
                        Navigator.of(context).pop();
                      },
                      width: 300.w,
                    ),
                  ],
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

showBreakDialog({required BuildContext context}) {
  return showDialog(
    context: context,
    builder: (BuildContext context) {
      return const ShowBreakDialog();
    },
  );
}
