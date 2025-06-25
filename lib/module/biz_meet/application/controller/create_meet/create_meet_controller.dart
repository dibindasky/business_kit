import 'package:bizkit/packages/file_picker/file_picker_helper.dart';
import 'package:bizkit/utils/constants/module/bizmeet_constants.dart';
import 'package:bizkit/utils/snackbar/flutter_toast.dart';
import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class CreateMeetController extends GetxController {
  final TextEditingController moderatorController = TextEditingController();
  // Stores selected meet type for meet creation
  Rx<MeetType> createMeetType = MeetType.offline.obs;
  Rx<MeetPriorityLevel> createPriorityLevel = MeetPriorityLevel.medium.obs;

    // List of selected files for upload (e.g., attachments)
  RxList<PlatformFile> selectedFiles = <PlatformFile>[].obs;

    // Method to handle file selection
  void pickFiles() async {
    final result = await FilePickerHelper.pickFilesUnder1MB(allowedExtensions: [
      'pdf',
      'jpeg',
      'png',
      'jpg',
    ]);
    if (result != null) {
      bool error = false;
      for (var file in result) {
        if (file.extension != null &&
            ['pdf', 'jpeg', 'png', 'jpg']
                .contains(file.extension!.toLowerCase())) {
          selectedFiles.insert(0, file);
        } else {
          error = true;
        }
      }
      if (error) {
        showCustomToast(
            message: 'Files of type pdf, jpeg, png, jpg can be used');
      }
    }
  }

    void changeTaskType(MeetType type) {
    createMeetType.value = type;
  }
    // Converts PriorityLevel enum to string
  String priorityLevelEnumToString(MeetPriorityLevel priorityLevel) {
    switch (priorityLevel) {
      case MeetPriorityLevel.medium:
        return 'medium';
      case MeetPriorityLevel.low:
        return 'low';
      case MeetPriorityLevel.high:
        return 'high';
      default:
        return '';
    }
  }

    // Converts PriorityLevel enum to string
  MeetPriorityLevel priorityLevelStringToEnum(String priorityLevel) {
    switch (priorityLevel) {
      case 'medium':
        return MeetPriorityLevel.medium;
      case 'low':
        return MeetPriorityLevel.low;
      case 'high':
        return MeetPriorityLevel.high;

      default:
        return MeetPriorityLevel.medium;
    }
  }

    void changePriorityLevel(MeetPriorityLevel level) {
    createPriorityLevel.value = level;
  }
}
