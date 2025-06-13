import 'package:animate_do/animate_do.dart';
import 'package:bizkit/module/biz_meet/application/controller/create_meet/create_meet_controller.dart';
import 'package:bizkit/module/biz_meet/application/presentation/screens/create_meet/widgets/participants_bottom_sheet.dart';
import 'package:bizkit/module/biz_meet/application/presentation/screens/create_meet/widgets/agenda_popup.dart';
import 'package:bizkit/module/biz_meet/application/presentation/widgets/add_attachments.dart';
import 'package:bizkit/module/task/application/presentation/widgets/drop_down.dart';
import 'package:bizkit/module/task/application/presentation/widgets/radio_button.dart';
import 'package:bizkit/utils/constants/colors.dart';
import 'package:bizkit/utils/constants/constant.dart';
import 'package:bizkit/utils/text_field/auto_fill_text_field.dart';
import 'package:bizkit/utils/widgets/event_button.dart';
import 'package:bizkit/utils/widgets/popup_button.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import '../../../../../../utils/constants/module/bizmeet_constants.dart';

class CreateMeetScreen extends StatelessWidget {
  const CreateMeetScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final createMeetController = Get.find<CreateMeetController>();
    return SafeArea(
      child: Scaffold(
        body: Stack(
          children: [
            Column(
              children: [
                const PopupBackButton(
                  title: 'Create Meet',
                ),
                Expanded(
                  child: SingleChildScrollView(
                    padding: EdgeInsets.only(bottom: 80.h),
                    child: Padding(
                      padding:
                          EdgeInsets.symmetric(horizontal: 20.w, vertical: 6.h),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text('Title',
                              style: Theme.of(context)
                                  .textTheme
                                  .displaySmall
                                  ?.copyWith(
                                    fontSize: 14,
                                    fontWeight: FontWeight.w400,
                                  )),
                          adjustHieght(3.h),
                          const AutocompleteTextField(
                              hintText: 'Title', borderColor: kyellow),
                          adjustHieght(3.h),
                          Text('Description',
                              style: Theme.of(context)
                                  .textTheme
                                  .displaySmall
                                  ?.copyWith(
                                    fontSize: 14,
                                    fontWeight: FontWeight.w400,
                                  )),
                          adjustHieght(3.h),
                          const AutocompleteTextField(
                            hintText: 'Description',
                            borderColor: kyellow,
                            maxLines: 5,
                          ),
                          adjustHieght(3.h),
                          Row(
                            children: [
                              Text('Moderator',
                                  style: Theme.of(context)
                                      .textTheme
                                      .displaySmall
                                      ?.copyWith(
                                        fontSize: 14,
                                        fontWeight: FontWeight.w400,
                                      )),
                              Text('   (optional)',
                                  style: Theme.of(context)
                                      .textTheme
                                      .displaySmall
                                      ?.copyWith(
                                        color: kGreyNormal,
                                        fontSize: 12,
                                        fontWeight: FontWeight.w400,
                                      )),
                            ],
                          ),
                          adjustHieght(3.h),
                          AutocompleteTextField(
                              onTap: () =>
                                  FocusManager.instance.primaryFocus?.unfocus(),
                              enabled: false,
                              controller:
                                  createMeetController.moderatorController,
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
                                    selectedColor: kyellow,
                                    selected: createMeetController
                                            .createMeetType.value ==
                                        MeetType.offline,
                                    text: 'Offline',
                                    onChanged: () {
                                      createMeetController
                                          .changeTaskType(MeetType.offline);
                                    }),
                                kWidth50,
                                CustomRadioButton(
                                    selectedColor: kyellow,
                                    selected: createMeetController
                                            .createMeetType.value ==
                                        MeetType.online,
                                    text: 'Online',
                                    onChanged: () {
                                      createMeetController
                                          .changeTaskType(MeetType.online);
                                    }),
                              ],
                            );
                          }),
                          adjustHieght(3.h),
                          adjustHieght(3.h),
                          Obx(() => createMeetController.createMeetType.value ==
                                  MeetType.offline
                              ? kempty
                              : Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    adjustHieght(3.h),
                                    Text('Venue',
                                        style: Theme.of(context)
                                            .textTheme
                                            .displaySmall
                                            ?.copyWith(
                                              fontSize: 14,
                                              fontWeight: FontWeight.w400,
                                            )),
                                    adjustHieght(3.h),
                                    const AutocompleteTextField(
                                      hintText: 'Venue',
                                    ),
                                  ],
                                )),
                          Row(
                            children: [
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    adjustHieght(3.h),
                                    Text('Date',
                                        style: Theme.of(context)
                                            .textTheme
                                            .displaySmall
                                            ?.copyWith(
                                              fontSize: 14,
                                              fontWeight: FontWeight.w400,
                                            )),
                                    adjustHieght(3.h),
                                    const AutocompleteTextField(
                                      hintText: 'Date',
                                    ),
                                  ],
                                ),
                              ),
                              kWidth30,
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    adjustHieght(3.h),
                                    Text('Time',
                                        style: Theme.of(context)
                                            .textTheme
                                            .displaySmall
                                            ?.copyWith(
                                              fontSize: 14,
                                              fontWeight: FontWeight.w400,
                                            )),
                                    adjustHieght(3.h),
                                    const AutocompleteTextField(
                                      hintText: 'Time',
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                          adjustHieght(3.h),
                          Text('Priority Level',
                              style: Theme.of(context)
                                  .textTheme
                                  .displaySmall
                                  ?.copyWith(
                                    fontSize: 14,
                                    fontWeight: FontWeight.w400,
                                  )),
                          adjustHieght(3.h),
                          Obx(() => CustomDropDown(
                              value: createMeetController
                                  .priorityLevelEnumToString(
                                      createMeetController
                                          .createPriorityLevel.value),
                              items: const <String>['low', 'medium', 'high'],
                              onChanged: (newValue) {
                                createMeetController.changePriorityLevel(
                                    createMeetController
                                        .priorityLevelStringToEnum(
                                            newValue ?? ''));
                              })),
                          adjustHieght(12.h),
                          Text('Participants',
                              style: Theme.of(context)
                                  .textTheme
                                  .displaySmall
                                  ?.copyWith(
                                    fontSize: 14,
                                    fontWeight: FontWeight.w400,
                                  )),
                          adjustHieght(3.h),
                          FadeIn(
                            animate: true,
                            child: GestureDetector(
                                onTap: () {
                                  showModalBottomSheet(
                                    constraints: BoxConstraints(
                                        maxHeight: khieght * 0.6),
                                    enableDrag: true,
                                    isDismissible: true,
                                    isScrollControlled: true,
                                    context: context,
                                    builder: (context) =>
                                        const ParticipantsBottomSheet(),
                                  );
                                },
                                child: const AbsorbPointer(
                                  child: AutocompleteTextField(
                                    enabled: false,
                                    hintText: 'Add Participants',
                                    suffixIcon: Icon(Icons.arrow_right),
                                  ),
                                )),
                          ),
                          adjustHieght(3.h),
                          const AddAttachmentsInBizMeet(),
                          adjustHieght(6.h),
                          Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text('Agenda',
                                    style: Theme.of(context)
                                        .textTheme
                                        .displaySmall
                                        ?.copyWith(
                                          fontSize: 14,
                                          fontWeight: FontWeight.w400,
                                        )),
                                Container(
                                  padding:
                                      const EdgeInsets.only(left: 3, right: 8),
                                  decoration: BoxDecoration(
                                      border: Border.all(color: kyellow),
                                      borderRadius: BorderRadius.circular(5)),
                                  child: GestureDetector(
                                    onTap: () {
                                      showDialog(
                                          context: context,
                                          builder: (context) =>
                                              const CreateAgendaPopup(
                                                afterTaskCreation: false,
                                              ));
                                    },
                                    child: Row(
                                      children: [
                                        const Icon(
                                          Icons.add,
                                          color: kyellow,
                                        ),
                                        Text('Add',
                                            style: Theme.of(context)
                                                .textTheme
                                                .displaySmall
                                                ?.copyWith(
                                                    fontSize: 14,
                                                    fontWeight: FontWeight.w400,
                                                    color: kyellow)),
                                      ],
                                    ),
                                  ),
                                )
                              ]),
                          adjustHieght(9.h),
                          Container(
                            height: 30.h,
                            width: double.infinity,
                            decoration: BoxDecoration(border: Border.all(color: kGreyNormal),borderRadius: BorderRadius.circular(5)),
                            child: Row(mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Icon(Icons.add,size: 17,),
                                kWidth5,
                                Text('Create New Agenda',
                                    style: Theme.of(context)
                                        .textTheme
                                        .displaySmall
                                        ?.copyWith(
                                            fontSize: 14,
                                            fontWeight: FontWeight.w400,
                                            )),
                              ],
                            ),
                          )
                        ],
                      ),
                    ),
                  ),
                ),
              ],
            ),
            Positioned(
              bottom: 10.h,
              left: 20.w,
              right: 20.w,
              child: Center(
                child: FadeInUp(
                  animate: true,
                  child: EventButton(
                    textColr: kwhite,
                    color: yellowGradient,
                    borderRadius: 10,
                    textStyle: Theme.of(context)
                        .textTheme
                        .bodySmall
                        ?.copyWith(fontSize: 13.sp),
                    width: 300.w,
                    text: 'Create Meet',
                    onTap: () {},
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
