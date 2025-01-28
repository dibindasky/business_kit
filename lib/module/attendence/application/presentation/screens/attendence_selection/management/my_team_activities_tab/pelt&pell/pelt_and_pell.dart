import 'package:bizkit/core/routes/routes.dart';
import 'package:bizkit/utils/constants/colors.dart';
import 'package:bizkit/utils/constants/constant.dart';
import 'package:bizkit/utils/widgets/event_button.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';

import 'widgets/pelt_and_pell_appbar.dart';

class AttendenceMsPeltAndPellScreen extends StatefulWidget {
  const AttendenceMsPeltAndPellScreen({super.key});

  @override
  State<AttendenceMsPeltAndPellScreen> createState() =>
      _AttendenceMsPeltAndPellScreenState();
}

class _AttendenceMsPeltAndPellScreenState
    extends State<AttendenceMsPeltAndPellScreen> {
  String? selectDepartment;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 15.0, vertical: 5),
          child: Column(
            children: [
              const AttendenceMsPeltAndPellAppbar(title: 'PELT&PELL'),
              adjustHieght(15.h),
              Card(
                elevation: 0,
                child: SizedBox(
                  width: 320.w,
                  height: 40.h,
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
                          selectDepartment ?? 'Select Department',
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
              adjustHieght(5.h),
              Expanded(
                child: ListView.builder(
                  itemCount: 10,
                  itemBuilder: (context, index) {
                    return Card(
                      elevation: 1,
                      child: Container(
                        width: 320.w,
                        height: 130.h,
                        decoration: BoxDecoration(
                          borderRadius: kBorderRadius10,
                        ),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                          children: [
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                              children: [
                                const CircleAvatar(
                                  radius: 25,
                                  backgroundColor: knill,
                                  backgroundImage: AssetImage(
                                    demoPerosnImgPeltandpell,
                                  ),
                                ),
                                Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      'Olivia Williams (uxui designer)',
                                      style: Theme.of(context)
                                          .textTheme
                                          .displayMedium
                                          ?.copyWith(fontSize: 12.sp),
                                    ),
                                    adjustHieght(10.h),
                                    Row(
                                      children: [
                                        Text(
                                          'LOCATION',
                                          style: Theme.of(context)
                                              .textTheme
                                              .displaySmall
                                              ?.copyWith(fontSize: 10.sp),
                                        ),
                                        adjustWidth(10.w),
                                        Text(
                                          'LOGIN TIME',
                                          style: Theme.of(context)
                                              .textTheme
                                              .displaySmall
                                              ?.copyWith(fontSize: 10.sp),
                                        ),
                                        adjustWidth(10.w),
                                        Text(
                                          'LOGOUT TIME',
                                          style: Theme.of(context)
                                              .textTheme
                                              .displaySmall
                                              ?.copyWith(fontSize: 10.sp),
                                        ),
                                      ],
                                    ),
                                    adjustHieght(5.h),
                                    Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.spaceBetween,
                                      children: [
                                        Text(
                                          'Bangalore',
                                          style: Theme.of(context)
                                              .textTheme
                                              .displayMedium
                                              ?.copyWith(fontSize: 11.sp),
                                        ),
                                        adjustWidth(15.w),
                                        Text(
                                          '9:00',
                                          style: Theme.of(context)
                                              .textTheme
                                              .displayMedium
                                              ?.copyWith(fontSize: 11.sp),
                                        ),
                                        adjustWidth(55.w),
                                        Text(
                                          '6:00',
                                          style: Theme.of(context)
                                              .textTheme
                                              .displayMedium
                                              ?.copyWith(fontSize: 11.sp),
                                        ),
                                      ],
                                    ),
                                  ],
                                ),
                              ],
                            ),
                            EventButton(
                              borderRadius: 7,
                              color:
                                  const LinearGradient(colors: [kneon, kneon]),
                              width: 290.w,
                              text: 'Change PELT / PELL',
                              textColr:
                                  Theme.of(context).colorScheme.onTertiary,
                              onTap: () {
                                GoRouter.of(context).pushNamed(
                                    Routes.attendenceMsChangePeltAndPell);
                              },
                            ),
                          ],
                        ),
                      ),
                    );
                  },
                ),
              )
            ],
          ),
        ),
      ),
    );
  }
}
