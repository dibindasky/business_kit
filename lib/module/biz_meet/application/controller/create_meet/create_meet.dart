import 'package:bizkit/utils/constants/module/task_constatnts.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class CreateMeetController extends GetxController {
  final TextEditingController moderatorController = TextEditingController();
  // Stores selected meet type for meet creation
  Rx<MeetType> createMeetType = MeetType.offline.obs;

    void changeTaskType(MeetType type) {
    createMeetType.value = type;
  }
}
