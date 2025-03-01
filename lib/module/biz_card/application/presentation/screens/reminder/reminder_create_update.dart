import 'dart:developer';

import 'package:bizkit/module/biz_card/application/controller/reminder/reminder_controller.dart';
import 'package:bizkit/module/biz_card/domain/model/reminder/create_reminder_model/create_reminder_model.dart';
import 'package:bizkit/module/biz_card/domain/model/reminder/reminders_success_responce/reminder.dart';
import 'package:bizkit/module/biz_card/domain/model/reminder/update_reminder_model/update_reminder_model.dart';
import 'package:bizkit/utils/bottom_sheets/date_bottom_sheet.dart';
import 'package:bizkit/utils/constants/colors.dart';
import 'package:bizkit/utils/constants/constant.dart';
import 'package:bizkit/utils/intl/intl_date_formater.dart';
import 'package:bizkit/utils/loading_indicator/loading_animation.dart';
import 'package:bizkit/utils/snackbar/flutter_toast.dart';
import 'package:bizkit/utils/snackbar/snackbar.dart';
import 'package:bizkit/utils/text_field/textform_field.dart';
import 'package:bizkit/utils/widgets/popup_button.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:go_router/go_router.dart';

final GlobalKey<FormState> reminderKey = GlobalKey<FormState>();

class BizcardReminderCreateUpdateScreen extends StatefulWidget {
  const BizcardReminderCreateUpdateScreen(
      {super.key, this.connectionId, this.cardId, this.reminder});

  final String? connectionId;
  final String? cardId;
  final Reminder? reminder;

  @override
  State<BizcardReminderCreateUpdateScreen> createState() =>
      _BizcardReminderCreateUpdateScreenState();
}

class _BizcardReminderCreateUpdateScreenState
    extends State<BizcardReminderCreateUpdateScreen> {
  String time = '';
  String date = '';
  bool showErrorTime = false;
  bool showErrorDate = false;
  DateTime reminderdates = DateTime.now();
  TimeOfDay timeOfDay = TimeOfDay.now();
  final TextEditingController _dateController = TextEditingController();

  @override
  void initState() {
    if (widget.reminder != null) {
      final reminderController = Get.find<ReminderController>();
      time = DateTimeFormater.extractTime(widget.reminder?.reminderDate ?? '');
      date = DateTimeFormater.formatYearMonthDate(
          widget.reminder?.reminderDate ?? '');
      reminderController.meetingLabelController.text =
          widget.reminder?.meetingLabel ?? '';
      reminderController.venueController.text = widget.reminder?.venue ?? '';
      reminderController.occasionController.text =
          widget.reminder?.occasion ?? '';
      reminderController.messageController.text =
          widget.reminder?.description ?? '';
    }
    super.initState();
  }

  @override
  void dispose() {
    _dateController.dispose();
    super.dispose();
  }

  void _handleDateSelection(String selectedDate) {
    setState(() {
      date = selectedDate;
      _dateController.text = selectedDate;
      reminderdates = DateTime.parse(selectedDate);
    });
  }

  @override
  Widget build(BuildContext context) {
    final reminderController = Get.find<ReminderController>();
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            children: [
              PopupBackButton(
                title: 'Reminders',
                onTap: () {
                  reminderController.meetingLabelController.clear();
                  reminderController.venueController.clear();
                  reminderController.occasionController.clear();
                  reminderController.messageController.clear();
                  GoRouter.of(context).pop(context);
                },
              ),
              Padding(
                padding: const EdgeInsets.only(left: 20, right: 20, top: 5),
                child: Column(
                  children: [
                    Form(
                      key: reminderKey,
                      child: Column(
                        children: [
                          CustomTextFormField(
                            validate: Validate.notNull,
                            suffixIcon: const Icon(
                              Icons.edit_outlined,
                            ),
                            hintText: 'Meeting label',
                            labelText: 'Write Meeting Label',
                            onTapOutside: () =>
                                FocusScope.of(context).unfocus(),
                            textCapitalization: TextCapitalization.sentences,
                            maxlegth: 100,
                            controller:
                                reminderController.meetingLabelController,
                            //controller: context.read<ReminderBloc>().labelController,
                            inputType: TextInputType.text,
                          ),
                          kHeight5,
                          CustomTextFormField(
                              validate: Validate.notNull,
                              suffixIcon: const Icon(
                                Icons.edit_outlined,
                              ),
                              labelText: 'Venue',
                              onTapOutside: () =>
                                  FocusScope.of(context).unfocus(),
                              controller: reminderController.venueController,
                              textCapitalization: TextCapitalization.sentences,
                              maxlegth: 100,
                              hintText: 'Venue',
                              //controller: context.read<ReminderBloc>().venueController,
                              inputType: TextInputType.text),
                          kHeight5,
                          CustomTextFormField(
                            validate: Validate.notNull,
                            suffixIcon: const Icon(
                              Icons.edit_outlined,
                            ),
                            labelText: 'Occasion',
                            hintText: 'Occasion',
                            onTapOutside: () =>
                                FocusScope.of(context).unfocus(),
                            controller: reminderController.occasionController,
                            textCapitalization: TextCapitalization.sentences,
                            maxlegth: 100,
                            //controller: context.read<ReminderBloc>().occationController,
                            inputType: TextInputType.text,
                          ),
                          Container(
                            padding: const EdgeInsets.only(top: 5),
                            width: double.infinity,
                            decoration: BoxDecoration(
                              color: Theme.of(context).scaffoldBackgroundColor,
                              borderRadius: const BorderRadius.all(
                                Radius.circular(7),
                              ),
                            ),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  'Message',
                                  style:
                                      Theme.of(context).textTheme.displayMedium,
                                ),
                                kHeight10,
                                CustomTextFormField(
                                  onTapOutside: () =>
                                      FocusScope.of(context).unfocus(),
                                  controller:
                                      reminderController.messageController,
                                  // controller:
                                  //     context.read<ReminderBloc>().messageController,
                                  validate: Validate.notNull,
                                  labelText: 'write here',
                                  hintText: 'Message',
                                  textCapitalization:
                                      TextCapitalization.sentences,
                                  maxLines: 3,
                                  maxlegth: 150,
                                ),
                              ],
                            ),
                          ),
                          kHeight5,
                          GestureDetector(
                            onTap: () {
                              showModalBottomSheet(
                                context: context,
                                isScrollControlled: true,
                                builder: (BuildContext context) {
                                  return DatePickingBottomSheet(
                                    datePicker: _dateController,
                                    initialDate: date == ''
                                        ? DateTime.now()
                                        : DateTime.parse(date),
                                    onPressed: _handleDateSelection,
                                  );
                                },
                              );
                            },
                            child: Container(
                              padding: const EdgeInsets.all(15),
                              decoration: BoxDecoration(
                                border: date == '' && showErrorDate
                                    ? Border.all(color: kred)
                                    : Border.all(color: kgrey),
                                borderRadius: const BorderRadius.all(
                                  Radius.circular(15),
                                ),
                              ),
                              child: Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  Text(
                                    date == '' ? 'Select the Date' : date,
                                    style: Theme.of(context)
                                        .textTheme
                                        .displaySmall,
                                  ),
                                  const Icon(
                                    Icons.calendar_month_outlined,
                                    color: neonShade,
                                  )
                                ],
                              ),
                            ),
                          ),
                          kHeight10,
                          InkWell(
                            onTap: () async {
                              final selectedTime = await showTimePicker(
                                barrierDismissible: true,
                                context: context,
                                initialTime:
                                    time == '' ? TimeOfDay.now() : timeOfDay,
                              );
                              if (selectedTime != null) {
                                setState(() {
                                  time =
                                      '${'${selectedTime.hour}'.length == 1 ? '0${selectedTime.hour}' : selectedTime.hour}:${'${selectedTime.minute}'.length == 1 ? '0${selectedTime.minute}' : selectedTime.minute}';
                                  timeOfDay = selectedTime;
                                  log('timeOfDay ==> $timeOfDay');
                                });
                              }
                            },
                            child: Container(
                              padding: const EdgeInsets.all(15),
                              decoration: BoxDecoration(
                                border: time == '' && showErrorTime
                                    ? Border.all(color: kred)
                                    : Border.all(color: kgrey),
                                borderRadius: const BorderRadius.all(
                                  Radius.circular(15),
                                ),
                              ),
                              child: Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  Text(
                                    time == '' ? 'Choose Time' : time,
                                    style: Theme.of(context)
                                        .textTheme
                                        .displaySmall,
                                  ),
                                  const Icon(Icons.alarm_add_sharp,
                                      color: neonShade)
                                ],
                              ),
                            ),
                          ),
                          kHeight20,
                          Obx(() {
                            // if (reminderController
                            //     .createReminderLoading.value) {
                            //   return const Center(
                            //       child: CircularProgressIndicator());
                            // }
                            return Row(
                              children: [
                                Expanded(
                                  child: InkWell(
                                    onTap: () =>
                                        GoRouter.of(context).pop(context),
                                    child: Card(
                                      elevation: 1,
                                      child: Container(
                                        height: kwidth * 0.1,
                                        decoration: BoxDecoration(
                                          border: Border.all(color: neonShade),
                                          borderRadius: const BorderRadius.all(
                                            Radius.circular(8),
                                          ),
                                        ),
                                        child: Center(
                                            child: Text(
                                          'Cancel',
                                          style: Theme.of(context)
                                              .textTheme
                                              .displaySmall
                                              ?.copyWith(color: kneonDark),
                                        )),
                                      ),
                                    ),
                                  ),
                                ),
                                kWidth10,
                                reminderController.createReminderLoading.value
                                    ? const Expanded(
                                        child: Center(
                                            child: SizedBox(
                                                height: 30,
                                                child: LoadingAnimation())),
                                      )
                                    : Expanded(
                                        child: InkWell(
                                          onTap: () {
                                            if (date == '') {
                                              setState(() {
                                                showErrorDate = true;
                                              });
                                              // showCustomToast(
                                              //     backgroundColor: kred,
                                              //     message: 'Choose date to continue');
                                            }
                                            if (time == '') {
                                              setState(() {
                                                showErrorTime = true;
                                              });
                                              // showCustomToast( 
                                              //     backgroundColor: kred,
                                              //     message: 'Choose time to continue');
                                            }
                                            if (time.isNotEmpty) {
                                              setState(() {
                                                showErrorTime = false;
                                              });
                                            }
                                            if (date.isNotEmpty) {
                                              setState(() {
                                                showErrorDate = false;
                                              });
                                            }
                                            if (reminderKey.currentState!
                                                .validate()) {
                                              widget.reminder?.id == null
                                                  ? reminderController
                                                      .createReminder(
                                                          createReminderModel:
                                                              CreateReminderModel(
                                                            bizcardId:
                                                                widget.cardId,
                                                            description:
                                                                reminderController
                                                                    .messageController
                                                                    .text,
                                                            meetingLabel:
                                                                reminderController
                                                                    .meetingLabelController
                                                                    .text,
                                                            occasion:
                                                                reminderController
                                                                    .occasionController
                                                                    .text,
                                                            reminderDate: DateTime(
                                                                    reminderdates
                                                                        .year,
                                                                    reminderdates
                                                                        .month,
                                                                    reminderdates
                                                                        .day)
                                                                .add(Duration(
                                                                    hours:
                                                                        timeOfDay
                                                                            .hour,
                                                                    minutes:
                                                                        timeOfDay
                                                                            .minute))
                                                                .toUtc()
                                                                .toString(),
                                                            venue: reminderController
                                                                .venueController
                                                                .text,
                                                          ),
                                                          context: context)
                                                  : reminderController
                                                      .updateReminder(
                                                      updateReminderModel: UpdateReminderModel(
                                                          bizcardId: widget.cardId ??
                                                              '',
                                                          reminderId: widget
                                                                  .reminder?.id ??
                                                              '',
                                                          description:
                                                              reminderController
                                                                  .messageController
                                                                  .text,
                                                          meetingLabel:
                                                              reminderController
                                                                  .meetingLabelController
                                                                  .text,
                                                          occasion: reminderController
                                                              .occasionController
                                                              .text,
                                                          reminderDate:
                                                              DateTimeFormater.convertToUtc(reminderdates.add(Duration(hours: timeOfDay.hour, minutes: timeOfDay.minute)))
                                                                  .toString(),
                                                          venue:
                                                              reminderController
                                                                  .venueController
                                                                  .text),
                                                      context: context,
                                                    );
                                            }
                                          },
                                          child: Card(
                                            elevation: 1,
                                            child: Container(
                                              height: kwidth * 0.1,
                                              decoration: const BoxDecoration(
                                                color: kneon,
                                                borderRadius: BorderRadius.all(
                                                  Radius.circular(8),
                                                ),
                                              ),
                                              padding: const EdgeInsets.all(10),
                                              child: Center(
                                                child: FittedBox(
                                                    child: Text(
                                                  widget.reminder?.id == null
                                                      ? 'Save & Notify'
                                                      : 'Update and notify',
                                                  style: Theme.of(context)
                                                      .textTheme
                                                      .displaySmall
                                                      ?.copyWith(color: kwhite),
                                                )),
                                              ),
                                            ),
                                          ),
                                        ),
                                      )
                              ],
                            );
                          }),
                          adjustHieght(kwidth * 0.10),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
