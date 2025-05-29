import 'package:bizkit/utils/constants/colors.dart';
import 'package:bizkit/utils/validators/validation_textfield.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:iconsax/iconsax.dart';

import '../constants/constant.dart';

class CustomTextFormField extends StatefulWidget {
  final String labelText;
  final String? hintText;
  final TextStyle? hintStyle;
  final TextEditingController? controller;
  final TextInputType? inputType;
  final bool obscureText;
  final VoidCallback? function;
  final VoidCallback? onTapOutside;
  final int? maxlegth;
  final double? height;
  final int? maxLines;
  final int? minLines;
  final Widget? prefixIcon;
  final Widget? suffixIcon;
  final Widget? prefix;
  final Color? clr;
  final Function(String value)? onChanaged;
  final Function(String? value)? onSubmitted;
  final VoidCallback? onTap;
  final String? Function(String?)? validator;
  final TextEditingController? password;
  final FocusNode? focusNode;
  final bool showUnderline;
  final Validate validate;
  final TextCapitalization textCapitalization;
  final bool enabled;
  final bool autofocus;
  final double textSize;
  final double? padding;
  final List<TextInputFormatter>? inputFormatters;
  final AutovalidateMode? autoValidateMode;
  final Color? fillColor;
  final TextInputAction? textInputAction;
  const CustomTextFormField(
      {Key? key,
      this.padding,
      this.hintStyle,
      this.autoValidateMode,
      this.inputFormatters,
      this.enabled = true,
      this.autofocus = false,
      this.prefix,
      this.onSubmitted,
      this.validate = Validate.none,
      this.password,
      this.showUnderline = false,
      this.clr,
      required this.labelText,
      this.prefixIcon,
      this.suffixIcon,
      this.controller,
      this.inputType = TextInputType.name,
      this.obscureText = false,
      this.maxlegth,
      this.height,
      this.maxLines,
      this.minLines,
      this.function,
      this.onTap,
      this.onChanaged,
      this.focusNode,
      this.hintText,
      this.validator,
      this.textSize = 0.033,
      this.fillColor,
      this.textInputAction,
      this.textCapitalization = TextCapitalization.none,
      this.onTapOutside})
      : super(key: key);

  @override
  State<CustomTextFormField> createState() => _CustomTextFormFieldState();
}

class _CustomTextFormFieldState extends State<CustomTextFormField> {
  // final FocusNode _focusNode = FocusNode();

  bool showEye = false;

  @override
  void initState() {
    super.initState();
    showEye = widget.obscureText;
    // _focusNode.addListener(() {
    //   setState(() {});
    // });
  }

  @override
  void dispose() {
    // _focusNode.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: widget.padding ?? 0),
      child: TextFormField(
        textInputAction: widget.textInputAction,
        inputFormatters: widget.inputFormatters,
        autofocus: widget.autofocus,
        autovalidateMode: widget.autoValidateMode,
        onTapOutside: (event) {
          if (widget.onTapOutside != null) {
            widget.onTapOutside!();
          }
        },
        enabled: widget.enabled,
        focusNode: widget.focusNode,
        onTap: widget.onTap,
        textCapitalization: widget.textCapitalization,
        maxLines: widget.maxLines ?? 1,
        minLines: widget.minLines,
        style: Theme.of(context).textTheme.displaySmall,
        maxLength: widget.maxlegth,
        onChanged: widget.onChanaged,
        onSaved: widget.onSubmitted,
        obscureText: showEye,
        controller: widget.controller,
        keyboardType: widget.inputType,
        decoration: InputDecoration(
          errorMaxLines: 4,
          fillColor: widget.fillColor,
          alignLabelWithHint: true,
          errorBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(15),
            borderSide: const BorderSide(color: kred, width: 1),
          ),

          errorStyle:
              Theme.of(context).textTheme.displaySmall?.copyWith(color: kred),
          counter: const SizedBox.shrink(),
          suffixIcon: widget.obscureText
              ? IconButton(
                  onPressed: () {
                    setState(() {
                      showEye = !showEye;
                    });
                  },
                  icon: Icon(
                    showEye ? Iconsax.eye_slash : Iconsax.eye,
                  ))
              : widget.suffixIcon,
          prefix: widget.prefix,
          // suffixIconColor: klightgrey,
          prefixIcon: widget.prefixIcon,
          // prefixIconColor: kwhite,
          // fillColor: textFieldFillColr,
          filled: true,
          hintText: widget.hintText,
          labelText: widget.labelText,
          // labelStyle: custumText(
          //   colr: widget.clr ?? klightgrey,
          // ),
          hintStyle: widget.hintStyle,
          disabledBorder: OutlineInputBorder(
            borderRadius: kBorderRadius10,
            borderSide: BorderSide(color: kGreyNormal.withOpacity(0.4)),
          ),
          enabledBorder: OutlineInputBorder(
            borderRadius: kBorderRadius10,
            borderSide: BorderSide(color: kGreyNormal.withOpacity(0.4)),
          ),
          border: widget.showUnderline
              ? UnderlineInputBorder(
                  borderSide: const BorderSide(),
                  borderRadius: BorderRadius.circular(7),
                )
              : null,
          focusedBorder: OutlineInputBorder(
            borderRadius: kBorderRadius10,
            borderSide: BorderSide(color: kGreyNormal.withOpacity(0.4)),
          ),
        ),
        validator: (value) {
          if (widget.validator != null) {
            return widget.validator!(value);
          } else {
            return ValidationTextField.validateTextField(
                validate: widget.validate,
                labelText: widget.labelText,
                value: value,
                password: widget.password?.text);
          }
        },
      ),
    );
  }
}
