import 'package:bizkit/utils/constants/colors.dart';
import 'package:bizkit/utils/constants/constant.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'widgets/pelt_and_pell_appbar.dart';
import 'widgets/pelt_and_pell_card.dart';

class AttendencePeltAndPellScreen extends StatelessWidget {
  const AttendencePeltAndPellScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 15.0, vertical: 5),
            child: Column(
              children: [
                const AttendencePeltAndPellAppbar(
                  title: 'PELT & PELL',
                ),
                adjustHieght(10.h),
                SizedBox(
                  height: khieght * .9,
                  child: Padding(
                    padding: const EdgeInsets.only(bottom: 30),
                    child: ListView.separated(
                        itemBuilder: (context, index) =>
                            const AttendencePeltAndPellCard(),
                        separatorBuilder: (context, index) => kHeight5,
                        itemCount: 10),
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
