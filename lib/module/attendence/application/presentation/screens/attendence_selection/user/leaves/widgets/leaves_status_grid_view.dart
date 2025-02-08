import 'package:bizkit/module/attendence/application/controller/leave/leave_controller.dart';
import 'package:bizkit/module/attendence/application/presentation/screens/attendence_selection/user/leaves/widgets/leave_status_container.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class AttendenceLeavesGridView extends StatelessWidget {
  final List<String> titles;
  final List<String> subtitles;
  const AttendenceLeavesGridView(
      {super.key, required this.titles, required this.subtitles});

  @override
  Widget build(BuildContext context) {
    final leaveController = Get.find<LeaveController>();
    return GridView.builder(
      shrinkWrap: true,
      itemCount: 4,
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        mainAxisSpacing: 5,
        crossAxisSpacing: 1,
        childAspectRatio: 1.9,
      ),
      itemBuilder: (context, index) {
        return AttendenceLeaveStatusContainer(
          title: titles[index],
          subtitle: subtitles[index],
        );
      },
    );
  }
}
