import 'package:bizkit/utils/constants/colors.dart';
import 'package:bizkit/utils/constants/constant.dart';
import 'package:bizkit/utils/formating/text_input_formating.dart';
import 'package:bizkit/utils/images/network_image_with_loader.dart';
import 'package:flutter/material.dart';

class EmployeeTimeSheetContainer extends StatelessWidget {
  const EmployeeTimeSheetContainer({
    super.key,
    required this.employeName,
    required this.employeDesignation,
    this.attendence,
    required this.employeProfile,
    required this.attendenceColor,
  });

  final String employeName;
  final String employeProfile;
  final String employeDesignation;
  final String? attendence;
  final Color attendenceColor;

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 0,
      child: ListTile(
        leading: SizedBox(
          height: 40,
          width: 40,
          child: NetworkImageWithLoader(
            radius: 30,
            employeProfile,
            errorWidget: const CircleAvatar(
              radius: 20,
              backgroundColor: kblack,
              child: Icon(Icons.person, color: kwhite),
            ),
          ),
        ),
        title: Text(employeName,
            style: Theme.of(context).textTheme.displaySmall?.copyWith(
                  fontSize: 13,
                )),
        subtitle: Text(employeDesignation,
            style: Theme.of(context)
                .textTheme
                .displaySmall
                ?.copyWith(color: kGreyNormal, fontSize: 11)),
        trailing: attendence != null
            ? Card(
                elevation: 0,
                color: attendenceColor,
                child: Padding(
                  padding:
                      const EdgeInsets.symmetric(vertical: 3, horizontal: 7),
                  child: Text(
                  capitalizeEachWord(attendence!) ,
                    style: Theme.of(context).textTheme.displaySmall?.copyWith(
                        fontSize: 10,
                        color: attendence == 'present' ? kwhite : kblack),
                  ),
                ),
              )
            : null,
      ),
    );
  }

  String capitalizeEachWord(String text) {
  return text.split(' ').map((word) => capitalizeFirstLetter(word)).join(' ');
}
}
