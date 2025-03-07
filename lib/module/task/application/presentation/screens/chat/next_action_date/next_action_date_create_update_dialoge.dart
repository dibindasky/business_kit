import 'package:bizkit/module/task/application/controller/chat/chat_controller.dart';
import 'package:bizkit/module/task/application/controller/task/task_controller.dart';
import 'package:bizkit/module/task/application/presentation/screens/create_task/widgets/deadline_chooser.dart';
import 'package:bizkit/module/task/application/presentation/widgets/task_textfrom_fireld.dart';
import 'package:bizkit/module/task/domain/model/folders/edit_task_responce/edit_task_responce.dart';
import 'package:bizkit/module/task/domain/model/folders/edit_task_responce/next_action_date.dart';
import 'package:bizkit/utils/constants/colors.dart';
import 'package:bizkit/utils/widgets/event_button.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:go_router/go_router.dart';

class NADCreateAndUpdateDialog extends StatelessWidget {
  NADCreateAndUpdateDialog(
      {super.key,
      this.nextActionDate,
      this.index,
      this.taskId,
      this.chat = false,
      this.isEdit = false});

  final bool? isEdit;
  final bool chat;
  final int? index;
  final String? taskId;
  final NextActionDate? nextActionDate;
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  @override
  Widget build(BuildContext context) {
    final CreateTaskController taskController =
        Get.find<CreateTaskController>();
    if (isEdit == true) {
      taskController.nexActiondateDescriptionController.text =
          nextActionDate?.description ?? '';
      taskController.nextActionDate.value = nextActionDate?.date ?? '';
    }
    return AlertDialog(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      title: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            isEdit == true ? 'Edit Next Action Date' : 'New Next Action Date',
            style: Theme.of(context)
                .textTheme
                .displaySmall
                ?.copyWith(fontSize: 14),
          ),
          GestureDetector(
            onTap: () {
              taskController.nexActiondateDescriptionController.clear();
              taskController.nextActionDate.value = '';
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
      content: Form(
        key: _formKey,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Obx(() => DeadlineChooserNextActionDate(
                  error: taskController.nextActionDateAddedError.value,
                  nextActionDate: nextActionDate,
                  nextActionFromEdit: isEdit,
                  onPressed: (date) {
                    taskController.nextActionDate.value = date;
                    taskController.nextActionDateAddedError.value = false;
                    FocusScope.of(context).unfocus();
                  },
                )),
            adjustHieght(10.h),
            TaskTextField(
              maxLines: 5,
              hintText: 'Description',
              maxLength: 150,
              textCapitalization: TextCapitalization.sentences,
              controller: taskController.nexActiondateDescriptionController,
              onTapOutside: () => FocusScope.of(context).unfocus(),
              validator: (value) {
                if (value!.isEmpty) {
                  return 'Description is required';
                }

                return null;
              },
            ),
            adjustHieght(15.h),
            Obx(
              () => Center(
                child: EventButton(
                    width: double.infinity,
                    textColr: kwhite,
                    color: neonNewLinearGradient,
                    text: taskController.loadingForNextActionDate.value
                        ? 'Loading....'
                        : isEdit == true
                            ? 'Update'
                            : 'Create',
                    onTap: () {
                      if (taskController.nextActionDate.value.isEmpty) {
                        taskController.nextActionDateAddedError.value = true;
                      }
                      if (_formKey.currentState!.validate()) {
                        if (taskController.nextActionDate.value.isEmpty) return;
                        if (chat) {
                          Get.find<ChatController>()
                              .addNextActionDateMessage(
                                  nextActionDate: NextActionDate(
                                date: taskController.nextActionDate.value,
                                description: taskController
                                    .nexActiondateDescriptionController.text,
                              ))
                              .then((value) => GoRouter.of(context).pop());
                          taskController.nexActiondateDescriptionController
                              .clear();
                          taskController.nextActionDate.value = '';
                        } else if (isEdit == true) {
                          taskController.editNextActionDate(
                              index: index!, context: context);
                        } else {
                          taskController.createNewNextActionDate(
                            context: context,
                            createNadModel: EditTaskModel(
                              taskId: taskId,
                            ),
                          );
                        }
                      }
                    }),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
