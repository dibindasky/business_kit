import 'package:bizkit/utils/constants/colors.dart';
import 'package:bizkit/utils/constants/constant.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class CustomDropDown extends StatelessWidget {
  const CustomDropDown(
      {super.key,
       this.label,
      required this.value,
      required this.items,
      required this.onChanged});
  final String? label;
  final String value;
  final List<String> items;
  final ValueChanged<String?> onChanged;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        label!=null?
        Text(
          label!,
          style: Theme.of(context).textTheme.displaySmall?.copyWith(
                fontSize: 14,
                fontWeight: FontWeight.w400,
              ),
        ):kempty,
        adjustHieght(3.h),
        DropdownButtonFormField<String>(
          value: value,
          items: items.map((String element) {
            return DropdownMenuItem<String>(
              value: element,
              child: Text(element[0].toUpperCase() + element.substring(1),
                  style: Theme.of(context).textTheme.displaySmall),
            );
          }).toList(),
          onChanged: onChanged,
          decoration: InputDecoration(
            filled: true,
            // fillColor: klightDarkGrey,
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(10),
              borderSide: BorderSide.none,
            ),
            contentPadding:
                EdgeInsets.symmetric(horizontal: 20.w, vertical: 5.h),
          ),
          // dropdownColor: klightDarkGrey,
        ),
      ],
    );
  }
}
