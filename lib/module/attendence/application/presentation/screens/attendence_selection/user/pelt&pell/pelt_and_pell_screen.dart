import 'package:bizkit/module/attendence/application/controller/pelt_and_pell/pelt_and_pell_controller.dart';
import 'package:bizkit/utils/constants/colors.dart';
import 'package:bizkit/utils/constants/constant.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'widgets/pelt_and_pell_appbar.dart';
import 'widgets/pelt_and_pell_card.dart';

class AttendencePeltAndPellScreen extends StatelessWidget {
  const AttendencePeltAndPellScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final peltAndPellController = Get.find<PeltAndPellController>();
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
                            AttendencePeltAndPellCard(
                                peltAndPellDetails: peltAndPellController
                                    .peltAndPellDetailsList[index]
                                    ),
                        separatorBuilder: (context, index) => kHeight5,
                        itemCount: peltAndPellController.peltAndPellDetailsList.length),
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
