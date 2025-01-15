import 'dart:ui';
import 'package:bizkit/module/task/application/controller/folder/folder_controller.dart';
import 'package:bizkit/module/task/application/presentation/widgets/task_textfrom_fireld.dart';
import 'package:bizkit/module/task/domain/model/folders/edit_folder_model/edit_folder_model.dart';
import 'package:bizkit/module/task/domain/model/folders/folder_model/folder_model.dart';
import 'package:bizkit/utils/constants/colors.dart';
import 'package:bizkit/utils/widgets/event_button.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:go_router/go_router.dart';

class TaskCreateNewFolderDialog extends StatelessWidget {
  final String? folderName;
  final String? folderId;

  TaskCreateNewFolderDialog({super.key, this.folderName, this.folderId});
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  @override
  Widget build(BuildContext context) {
    final TextEditingController folderNameController = TextEditingController();
    if (folderName != null) {
      folderNameController.text = folderName!;
    }
    final folderController = Get.find<TaskFolderController>();

    return Obx(
      () {
        final isLoading = folderController.isLoading.value;

        return Stack(
          children: [
            AlertDialog(
              backgroundColor: Theme.of(context).scaffoldBackgroundColor,
              title: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    folderName != null ? 'Edit Folder' : 'New Folder',
                    style: Theme.of(context)
                        .textTheme
                        .displaySmall
                        ?.copyWith(fontSize: 15.sp),
                  ),
                  GestureDetector(
                    onTap: () {
                      GoRouter.of(context).pop();
                    },
                    child: const CircleAvatar(
                      radius: 18,
                      backgroundColor: kblack,
                      child: Icon(
                        Icons.close,
                        color: kwhite,
                        size: 17,
                      ),
                    ),
                  )
                ],
              ),
              content: SingleChildScrollView(
                child: Form(
                  key: _formKey,
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      adjustHieght(3.h),
                      TaskTextField(
                        validator: (value) {
                          if (value!.isEmpty) {
                            return 'Folder name is required';
                          }

                          return null;
                        },
                        showBorder: false,
                        hintText: 'Enter your folder name',
                        controller: folderNameController,
                      ),
                      // adjustHieght(10.h),
                    ],
                  ),
                ),
              ),
              actions: [
                Center(
                  child: EventButton(
                    color: neonNewLinearGradient,
                    width: 160.w,
                    textColr: kwhite,
                    text: folderName != null ? 'Save Changes' : 'Create Folder',
                    onTap: () {
                      if (_formKey.currentState!.validate()) {
                        if (folderName != null && folderId != null) {
                          folderController.editFolderName(
                              editFolderName: EditFolderModel(
                                  folderName: folderNameController.text,
                                  folderId: folderId));
                        } else {
                          folderController.createNewFolder(
                            folder: FolderModel(
                              folderName: folderNameController.text,
                              tasks: [],
                            ),
                          );
                        }
                        GoRouter.of(context).pop();
                      }
                    },
                  ),
                ),
              ],
            ),
            if (isLoading)
              BackdropFilter(
                filter: ImageFilter.blur(sigmaX: 2, sigmaY: 2),
                child: const Center(
                  child: CircularProgressIndicator(
                    strokeWidth: 3,
                  ),
                ),
              ),
          ],
        );
      },
    );
  }
}

void showCreateFolderDialog(BuildContext context,
    {String? folderName, String? folderId}) {
  showDialog(
    context: context,
    builder: (BuildContext context) {
      return TaskCreateNewFolderDialog(
        folderName: folderName,
        folderId: folderId,
      );
    },
  );
}
