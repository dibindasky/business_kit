import 'package:bizkit/module/biz_meet/application/controller/create_meet/create_meet.dart';
import 'package:bizkit/module/task/application/presentation/widgets/radio_button.dart';
import 'package:bizkit/utils/constants/colors.dart';
import 'package:bizkit/utils/constants/constant.dart';
import 'package:bizkit/utils/text_field/auto_fill_text_field.dart';
import 'package:bizkit/utils/widgets/popup_button.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

class CreateMeetScreen extends StatelessWidget {
  const CreateMeetScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final createMeetController= Get.find<CreateMeetController>();
    return SafeArea(
      child: Scaffold(
        body: Column(
          children: [
            const PopupBackButton(
              title: 'Create Meet',
            ),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 6.h),
              child: Column(crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Title',
                      style: Theme.of(context).textTheme.displaySmall?.copyWith(
                            fontSize: 14,
                            fontWeight: FontWeight.w400,
                          )),
                          adjustHieght(3.h),
                  AutocompleteTextField(hintText: 'Title', borderColor: kyellow),
                  adjustHieght(3.h),
                  Text('Description',
                      style: Theme.of(context).textTheme.displaySmall?.copyWith(
                            fontSize: 14,
                            fontWeight: FontWeight.w400,
                          )),
                          adjustHieght(3.h),
                  AutocompleteTextField(hintText: 'Description', borderColor: kyellow,maxLines: 5,),
                  adjustHieght(3.h),
                   Row(
                     children: [
                       Text('Moderator',
                          style: Theme.of(context).textTheme.displaySmall?.copyWith(
                                fontSize: 14,
                                fontWeight: FontWeight.w400,
                              )),
                       Text('   (optional)',
                          style: Theme.of(context).textTheme.displaySmall?.copyWith(
                            color: kGreyNormal,
                                fontSize: 12,
                                fontWeight: FontWeight.w400,
                              )),
                     ],
                   ),
                          adjustHieght(3.h),
                   AutocompleteTextField(
                                onTap: () => FocusManager.instance.primaryFocus
                                    ?.unfocus(),
                                enabled: false,
                                controller: createMeetController.moderatorController,
                                autoValidateMode:
                                    AutovalidateMode.onUserInteraction,
                                hintText: 'Business Category *',
                                autocompleteItems: const [
                                  'Nil',
                                  'employee 1',
                                  'employee 2',
                                  'employee 3'
                                ]),
                                adjustHieght(3.h),
                                Obx(() {
      return Row(
        mainAxisAlignment: MainAxisAlignment.start,
        children: [
          CustomRadioButton(
            selectedColor:kyellow,
              selected: createMeetController.createMeetType.value == MeetType.offline,
              text: 'Offline',
              onChanged: () {
                createMeetController.changeTaskType(MeetType.offline);
              }),
          kWidth50,
          CustomRadioButton(
            selectedColor: kyellow,
              selected: createMeetController.createMeetType.value == MeetType.online,
              text: 'Online',
              onChanged: () {
                createMeetController.changeTaskType(MeetType.online);
              }),
        ],
      );
    }),
                ],
              ),
            )
          ],
        ),
      ),
    );
  }
}
