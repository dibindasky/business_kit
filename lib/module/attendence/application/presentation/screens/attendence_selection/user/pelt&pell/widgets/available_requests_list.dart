import 'package:bizkit/module/attendence/application/controller/pelt_and_pell/pelt_and_pell_controller.dart';
import 'package:bizkit/module/attendence/application/presentation/screens/attendence_selection/user/pelt&pell/widgets/pelt_and_pell_card.dart';
import 'package:bizkit/utils/constants/colors.dart';
import 'package:bizkit/utils/constants/constant.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class AvailableRequestsList extends StatelessWidget {
  const AvailableRequestsList({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    final peltAndPellController = Get.find<PeltAndPellController>();
    return SizedBox(
      height: khieght * .7,
      child: Padding(
        padding: const EdgeInsets.only(bottom: 30),
        child: ListView.separated(
            physics: const NeverScrollableScrollPhysics(),
            shrinkWrap: false,
            itemBuilder: (context, index) => AttendencePeltAndPellCard(
                peltAndPellDetails:
                    peltAndPellController.peltAndPellDetailsList[index]),
            separatorBuilder: (context, index) => kHeight5,
            itemCount: peltAndPellController.peltAndPellDetailsList.length),
      ),
    );
  }
}
