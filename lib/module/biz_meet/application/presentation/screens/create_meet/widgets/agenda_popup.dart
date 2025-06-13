import 'package:bizkit/module/biz_meet/application/presentation/widgets/add_attachments.dart';
import 'package:bizkit/module/task/application/presentation/widgets/task_textfrom_fireld.dart';
import 'package:bizkit/utils/constants/colors.dart';
import 'package:bizkit/utils/constants/constant.dart';
import 'package:bizkit/utils/text_field/auto_fill_text_field.dart';
import 'package:bizkit/utils/widgets/event_button.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';

class CreateAgendaPopup extends StatelessWidget {
  const CreateAgendaPopup({
    super.key,
    this.afterTaskCreation,
    this.meetId,
    this.title,
    this.description,
    this.subMeetId,
    this.isEdit = false,
  });

  final bool? afterTaskCreation;
  final bool isEdit;
  final String? meetId;
  final String? title;
  final String? description;
  final String? subMeetId;

  @override
  Widget build(BuildContext context) {
    final titleController = TextEditingController(text: title);
    final descriptionController = TextEditingController(text: description);

    final formKey = GlobalKey<FormState>(); // GlobalKey for Form

    return Dialog(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10.0)),
      child: Container(
        padding: const EdgeInsets.all(20.0),
        width: 450.h,
        child: Form(
          key: formKey,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    isEdit ? 'Edit Agenda' : 'Create Agenda',
                    style: Theme.of(context)
                        .textTheme
                        .displaySmall
                        ?.copyWith(fontSize: 15),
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
              SizedBox(height: 9.h),
              TaskTextField(
                fillColor: knill,
                // onTapOutside: () => FocusScope.of(context).unfocus(),
                hintText: 'Title',
                controller: titleController,
                maxLength: 50,

                validator: (value) {
                  if (value == null || value.trim().isEmpty) {
                    return 'title is required';
                  }
                  if (value.length < 3) {
                    return 'title must have at least 4 characters';
                  }
                  return null;
                },
              ),
              SizedBox(height: 10.h),
              TaskTextField(
                maxLines: 5,
                maxLength: 500, fillColor: knill,
                // onTapOutside: () => FocusScope.of(context).unfocus(),
                textCapitalization: TextCapitalization.sentences,
                hintText: 'Description',
                validator: (value) {
                  if (value == null || value.trim().isEmpty) {
                    return 'description is required';
                  }
                  // if (value.length < 5) {
                  //   return 'Subtask description must have at least 4 characters';
                  // }
                  return null;
                },
                controller: descriptionController,
              ),
              SizedBox(
                height: 10.h,
              ),
              Row(
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // adjustHieght(3.h),
                        TaskTextField(
                          fillColor: knill,
                          // onTapOutside: () => FocusScope.of(context).unfocus(),
                          hintText: 'Time',
                          controller: titleController,
                          maxLength: 50,
                        ),
                      ],
                    ),
                  ),
                  kWidth20,
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // adjustHieght(3.h),
                        TaskTextField(
                          fillColor: knill,
                          // onTapOutside: () => FocusScope.of(context).unfocus(),
                          hintText: 'Buffer Time',
                          controller: titleController,
                          maxLength: 50,
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              const AddAttachmentsInBizMeet(), 
              SizedBox(height: 20.h),
              SizedBox(
                width: double.infinity,
                child: EventButton(
                  textColr: Theme.of(context).colorScheme.onTertiary,
                  color: yellowGradient,
                  text: 'Create Agenda',
                  onTap: () {
                    if (formKey.currentState?.validate() ?? false) {
                      if (isEdit) {
                      } else {
                        // Create new subtask
                        // final subtasks = SubTasks(
                        //   title: titleController.text,
                        //   description: descriptionController.text,
                        //   isCompleted: false,
                        // );

                        if (afterTaskCreation == true) {
                          // controller.addSubTask(
                          //     context: context,
                          //     newsubtask: SubTaskAddModel(
                          //       meetId: meetId,
                          //       subTask: subtasks,
                          //     ),
                          //     meetId: meetId ?? '');
                        } else {
                          // controller.createSubtaskBeforeTaskCreation(
                          //   context: context,
                          //   subTask: SubTask(
                          //     title: titleController.text,
                          //     description: descriptionController.text,
                          //     isCompleted: false,
                          //   ),
                          // );
                          FocusScope.of(context).unfocus();
                          // GoRouter.of(context).pop();
                        }
                      }
                      // GoRouter.of(context).pop();
                    }
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
