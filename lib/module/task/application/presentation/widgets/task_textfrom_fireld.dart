import 'package:bizkit/utils/constants/colors.dart';
import 'package:flutter/material.dart';

class TaskTextField extends StatelessWidget {
  const TaskTextField(
      {Key? key,
      this.fillColor,
      this.hintText,
      this.icon,
      this.suffixIcon,
      this.maxLines,
      this.showBorder = false,
      this.textColor = klightgrey,
      this.labelText,
      this.prefixIcon,
      this.controller,
      this.textCapitalization,
      this.autovalidateMode = AutovalidateMode.onUserInteraction,
      this.onChanged,
      this.onTapOutside,
      this.maxLength,
      this.validator,
      this.enabled = true,
      this.autofocus = false,
      this.onTap,
      this.onSubmitted,
      this.textImputAction})
      : super(key: key);

  final Function(String? value)? onSubmitted;
  final Color? fillColor;
  final Color? textColor;
  final String? hintText;
  final String? labelText;
  final VoidCallback? onTapOutside;
  final IconData? icon;
  final TextCapitalization? textCapitalization;
  final Widget? suffixIcon;
  final Widget? prefixIcon;
  final int? maxLines;
  final int? maxLength;
  final bool showBorder;
  final TextEditingController? controller;
  final Function(String)? onChanged;
  final void Function()? onTap;
  final String? Function(String?)? validator;
  final bool? enabled;
  final bool autofocus;
  final TextInputAction? textImputAction;
  final AutovalidateMode? autovalidateMode;

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      autofocus: autofocus,
      onFieldSubmitted: onSubmitted,
      textInputAction: textImputAction,
      showCursor: true,
      enabled: enabled,
      autovalidateMode: autovalidateMode,
      textCapitalization: textCapitalization ?? TextCapitalization.words,
      style: Theme.of(context).textTheme.displaySmall,
      maxLines: maxLines,
      onChanged: onChanged,
      maxLength: maxLength,
      onTap: onTap,
      onTapOutside: (event) {
        if (onTapOutside != null) {
          onTapOutside!();
        }
      },
      controller: controller,
      validator: validator,
      decoration: InputDecoration(
        alignLabelWithHint: true,
        counter: const SizedBox.shrink(),
        // contentPadding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 5.h),

        hintText: hintText,
        hintStyle: Theme.of(context)
            .textTheme
            .displaySmall
            ?.copyWith(color: kGreyNormal),
        labelText: labelText,
        labelStyle: TextStyle(color: textColor),
        filled: true,
        errorMaxLines: 3,
        focusedErrorBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(10),
            borderSide: const BorderSide(width: 1, color: kred)),
        errorStyle:
            Theme.of(context).textTheme.displaySmall?.copyWith(color: kred),
        errorBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(10),
            borderSide: const BorderSide(width: 1, color: kred)),
        fillColor: fillColor ?? Theme.of(context).scaffoldBackgroundColor,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide:
              showBorder ? const BorderSide(color: kneon) : BorderSide.none,
        ),
        suffixIcon: suffixIcon,
        prefixIcon: prefixIcon,
      ),
    );
  }
}
