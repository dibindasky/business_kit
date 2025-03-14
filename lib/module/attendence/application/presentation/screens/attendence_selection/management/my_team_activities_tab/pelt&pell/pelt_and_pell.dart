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
              GestureDetector(
                onTap: () {
                  GoRouter.of(context)
                      .pushNamed(Routes.attendancePellAndPeltMsEmployeeList);
                },
                child: Padding(
                  padding: const EdgeInsets.all(10),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        'Employees',
                        style: Theme.of(context).textTheme.titleMedium,
                      ),
                      const Icon(Icons.arrow_forward_rounded)
                    ],
                  ),
                ),
              ),
              Expanded(
                child: ListView.separated(
                  separatorBuilder: (context, index) {
                    return kHeight10;
                  },
                  itemCount: 10,
                  itemBuilder: (context, index) {
                    return Card(
                      elevation: 0,
                      child: Container(
                        width: 320.w,
                        // height: 90.h,
                        decoration: BoxDecoration(
                          borderRadius: kBorderRadius10,
                        ),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.start,
                          children: [
                            Padding(
                              padding: const EdgeInsets.only(
                                  left: 15, top: 10, bottom: 10),
                              child: Align(
                                alignment: Alignment.topLeft,
                                child: Text(
                                  'Work Shift',
                                  style:
                                      Theme.of(context).textTheme.displaySmall,
                                ),
                              ),
                            ),

                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                              children: [
                                // kWidth10,
                                Container(
                                  height: 35.h,
                                  width: 90.w,
                                  decoration: BoxDecoration(
                                      color: const Color.fromARGB(
                                          255, 233, 233, 233),
                                      borderRadius: BorderRadius.circular(5)),
                                  child: Center(
                                      child: Text(
                                    'Work Mode',
                                    style: Theme.of(context)
                                        .textTheme
                                        .displaySmall,
                                  )),
                                ),
                                // kWidth10,
                                Container(
                                  height: 35.h,
                                  width: 90.w,
                                  decoration: BoxDecoration(
                                      color: const Color.fromARGB(
                                          255, 233, 233, 233),
                                      borderRadius: BorderRadius.circular(5)),
                                  child: Column(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: [
                                      Text(
                                        'Login',
                                        style: Theme.of(context)
                                            .textTheme
                                            .displaySmall
                                            ?.copyWith(
                                                fontWeight: FontWeight.bold),
                                      ),
                                      Text('10:00 AM',
                                          style: Theme.of(context)
                                              .textTheme
                                              .displaySmall),
                                    ],
                                  ),
                                ),
                                // kWidth10,
                                Container(
                                  height: 35.h,
                                  width: 90.w,
                                  decoration: BoxDecoration(
                                      color: const Color.fromARGB(
                                          255, 233, 233, 233),
                                      borderRadius: BorderRadius.circular(5)),
                                  child: Column(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: [
                                      Text(
                                        'Logout',
                                        style: Theme.of(context)
                                            .textTheme
                                            .displaySmall
                                            ?.copyWith(
                                                fontWeight: FontWeight.bold),
                                      ),
                                      Text('07:00 PM',
                                          style: Theme.of(context)
                                              .textTheme
                                              .displaySmall),
                                    ],
                                  ),
                                ),
                                // kWidth10,
                              ],
                            ),
                            // adjustHieght(15),
                            Padding(
                              padding: const EdgeInsets.only(
                                  left: 15, right: 10, top: 10, bottom: 15),
                              child: Align(
                                alignment: Alignment.topLeft,
                                child: Text(
                                  'Manjeri, Malappuram, Kerala, India.',
                                  style:
                                      Theme.of(context).textTheme.displaySmall,
                                ),
                              ),
                            )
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
