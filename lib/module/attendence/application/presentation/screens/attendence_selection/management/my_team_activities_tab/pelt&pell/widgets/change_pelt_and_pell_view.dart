import 'package:bizkit/module/attendence/application/presentation/screens/attendence_selection/management/my_team_activities_tab/pelt&pell/widgets/pelt_and_pell_appbar.dart';
import 'package:bizkit/utils/constants/colors.dart';
import 'package:bizkit/utils/constants/constant.dart';
import 'package:bizkit/utils/widgets/event_button.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

class AttendenceMsChangePeltAndPellView extends StatefulWidget {
  const AttendenceMsChangePeltAndPellView({super.key});

  @override
  State<AttendenceMsChangePeltAndPellView> createState() =>
      _AttendenceMsChangePeltAndPellViewState();
}

class _AttendenceMsChangePeltAndPellViewState
    extends State<AttendenceMsChangePeltAndPellView> {
  String? departmentType;
  String? selectEmployee;
  TimeOfDay timeOfDay = TimeOfDay.now();
  String time = '';
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 15.0, vertical: 5),
            child: Column(
              children: [
                const AttendenceMsPeltAndPellAppbar(
                  title: 'PELT&PELL',
                  fromChangePeltAndPell: true,
                ),
                adjustHieght(15.h),
                Card(
                  elevation: 0,
                  child: Container(
                    width: 320.w,
                    height: 45.h,
                    decoration: BoxDecoration(
                      borderRadius: kBorderRadius5,
                    ),
                    child: DropdownButtonHideUnderline(
                      child: DropdownButton<String>(
                        isExpanded: true,
                        icon: const Padding(
                          padding: EdgeInsets.symmetric(horizontal: 15),
                          child: Icon(Icons.keyboard_arrow_down_rounded),
                        ),
                        hint: Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 17),
                          child: Text(departmentType ?? 'Department',
                              style: Theme.of(context).textTheme.displaySmall),
                        ),
                        items: <String>[
                          'Hr',
                          'Development',
                          'Test',
                          'Other',
                        ].map<DropdownMenuItem<String>>((String value) {
                          return DropdownMenuItem<String>(
                            value: value,
                            child: Text(value,
                                style:
                                    Theme.of(context).textTheme.displaySmall),
                          );
                        }).toList(),
                        onChanged: (String? value) {
                          setState(() {
                            departmentType = value;
                          });
                        },
                      ),
                    ),
                  ),
                ),
                adjustHieght(5.h),
                Card(
                  elevation: 0,
                  child: Container(
                    width: 320.w,
                    height: 45.h,
                    decoration: BoxDecoration(
                      borderRadius: kBorderRadius5,
                    ),
                    child: DropdownButtonHideUnderline(
                      child: DropdownButton<String>(
                        isExpanded: true,
                        icon: const Padding(
                          padding: EdgeInsets.symmetric(horizontal: 15),
                          child: Icon(Icons.keyboard_arrow_down_rounded),
                        ),
                        hint: Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: Chip(
                            backgroundColor: kblack.withOpacity(0.9),
                            deleteIconColor:
                                Theme.of(context).colorScheme.primary,
                            side: BorderSide.none,
                            onDeleted: () {},
                            label: Text(selectEmployee ?? 'Select Employee',
                                style: Theme.of(context).textTheme.bodySmall),
                          ),
                        ),
                        items: <String>[
                          'Dibin',
                          'Athul',
                          'Febin',
                          'Abhijith',
                          'Arun',
                          'vishnu',
                        ].map<DropdownMenuItem<String>>((String value) {
                          return DropdownMenuItem<String>(
                            value: value,
                            child: Text(value,
                                style:
                                    Theme.of(context).textTheme.displaySmall),
                          );
                        }).toList(),
                        onChanged: (String? value) {
                          setState(() {
                            selectEmployee = value;
                          });
                        },
                      ),
                    ),
                  ),
                ),
                adjustHieght(15.h),
                Card(
                  elevation: 0,
                  child: Container(
                    width: 320.w,
                    height: 100.h,
                    decoration: BoxDecoration(
                      borderRadius: kBorderRadius5,
                    ),
                    child: TextField(
                      onTapOutside: (event) => FocusScope.of(context).unfocus(),
                      style: Theme.of(context).textTheme.displaySmall,
                      expands: true,
                      maxLines: null,
                      minLines: null,
                      decoration: InputDecoration(
                          fillColor: knill,
                          enabledBorder: InputBorder.none,
                          border: InputBorder.none,
                          disabledBorder: InputBorder.none,
                          focusedBorder: InputBorder.none,
                          hintText: 'Reason for change in PELT',
                          hintStyle: Theme.of(context).textTheme.displaySmall),
                    ),
                  ),
                ),
                adjustHieght(15.h),
                GestureDetector(
                  onTap: () async {
                    final selectedTime = await showTimePicker(
                      barrierDismissible: true,
                      context: context,
                      initialTime: time == '' ? TimeOfDay.now() : timeOfDay,
                    );
                    if (selectedTime != null) {
                      setState(() {
                        time =
                            '${'${selectedTime.hour}'.length == 1 ? '0${selectedTime.hour}' : selectedTime.hour}:${'${selectedTime.minute}'.length == 1 ? '0${selectedTime.minute}' : selectedTime.minute}';
                        timeOfDay = selectedTime;
                      });
                    }
                  },
                  child: Card(
                    elevation: 0,
                    child: Container(
                      width: 320.w,
                      height: 45.h,
                      decoration: BoxDecoration(
                        borderRadius: kBorderRadius5,
                      ),
                      child: Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 17),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              time == '' ? 'PELT change from' : time,
                              style: Theme.of(context).textTheme.displaySmall,
                            ),
                            const Icon(Icons.timer),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
                adjustHieght(5.h),
                GestureDetector(
                  onTap: () {
                    showDatePicker(
                      context: context,
                      firstDate: DateTime.now(),
                      lastDate: DateTime(2025),
                    );
                  },
                  child: Card(
                    elevation: 0,
                    child: Container(
                      width: 320.w,
                      height: 45.h,
                      decoration: BoxDecoration(
                        borderRadius: kBorderRadius5,
                      ),
                      child: Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 17),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              'PELL change from',
                              style: Theme.of(context).textTheme.displaySmall,
                            ),
                            const Icon(Icons.calendar_month_sharp),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
                adjustHieght(30.h),
                EventButton(
                  textColr: kwhite,
                  showGradiant: false,
                  // color: neonNewLinearGradient,
                  text: 'Change PELT',
                  onTap: () {
                    Get.back(id: 22);
                  },
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
