import 'dart:developer';

import 'package:bizkit/utils/constants/colors.dart';
import 'package:bizkit/utils/constants/constant.dart';
import 'package:bizkit/utils/validators/validation_textfield.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class AutocompleteTextField extends StatefulWidget {
  final String? label;
  final String? hintText;
  final TextEditingController? controller;
  final TextInputType? inputType;
  final bool obscureText;
  final bool showDropdown;
  final bool showDropdownOnTap;
  final bool enabled;
  final bool doAutoFill;
  final int? maxLength;
  final int? maxLines;
  final Widget? prefixIcon;
  final Widget? suffixIcon;
  final Color? hintColor;
  final Function(String value)? onChanged;
  final VoidCallback? onTap;
  final Function(String value)? onDropDownSelection;
  final FocusNode? focusNode;
  final UnderlineInputBorder? border;
  final List<String>? autocompleteItems;
  final Validate validate;
  final TextCapitalization textCapitalization;
  final AutovalidateMode? autoValidateMode;
  final List<TextInputFormatter>? inputFormatters;
  final Color? borderColor;

  const AutocompleteTextField({
    this.borderColor,
    this.autoValidateMode,
    this.border,
    Key? key,
    this.doAutoFill = true,
    this.showDropdown = false,
    this.textCapitalization = TextCapitalization.none,
    this.enabled = true,
    this.showDropdownOnTap = false,
    this.validate = Validate.none,
    this.onDropDownSelection,
    this.label,
    this.controller,
    this.inputType,
    this.obscureText = false,
    this.maxLength,
    this.maxLines,
    this.prefixIcon,
    this.suffixIcon,
    this.hintColor,
    this.onChanged,
    this.onTap,
    this.focusNode,
    this.autocompleteItems,
    this.hintText,
    this.inputFormatters,
  }) : super(key: key);

  @override
  _AutocompleteTextFieldState createState() => _AutocompleteTextFieldState();
}

class _AutocompleteTextFieldState extends State<AutocompleteTextField> {
  List<String> filteredAutocompleteItems = [];
  bool isDropdownVisible = false;

  List<String> convertListToLowercaseExceptFirst(List<String> inputList) {
    List<String> result = [];
    for (String str in inputList) {
      if (str.isNotEmpty) {
        result.add(
            str.substring(0, 1).toUpperCase() + str.substring(1).toLowerCase());
      } else {
        result.add(str.toLowerCase());
      }
    }
    return result;
  }

  @override
  void initState() {
    if (widget.doAutoFill) {
      if (widget.autocompleteItems != null &&
          widget.autocompleteItems!.isNotEmpty) {
        filteredAutocompleteItems =
            convertListToLowercaseExceptFirst(widget.autocompleteItems!);
      }
      if (widget.autocompleteItems != null &&
          widget.autocompleteItems!.length == 1 &&
          widget.controller!.text == '') {
        widget.controller!.text = widget.autocompleteItems![0];
      }
    }
    super.initState();
  }

  FocusNode myFocusNode = FocusNode();

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(top: 5, bottom: 5),
      child: Column(
        children: [
          GestureDetector(
            onTapDown: (details) {
              if ((widget.autocompleteItems != null &&
                      widget.autocompleteItems!.isNotEmpty) ||
                  widget.showDropdown) {
                if (!widget.enabled && isDropdownVisible) {
                  setState(() {
                    isDropdownVisible = !isDropdownVisible;
                    // if (isDropdownVisible) {
                    //   showPopUpMenue(context, details);
                    // }
                  });
                } else {
                  setState(() {
                    isDropdownVisible = true;
                    if (!widget.enabled) {
                      filteredAutocompleteItems = widget.autocompleteItems!;
                    }
                    // showPopUpMenue(context, details);
                  });
                }
              }
              if (widget.onTap != null) {
                widget.onTap!.call();
              }
            },
            child: TextFormField(
                inputFormatters: widget.inputFormatters,
                autovalidateMode: widget.autoValidateMode,
                // buildCounter: (context, {int currentLength,bool isFocused,int? maxLength}) =>SizedBox.shrink() ,
                textCapitalization: widget.textCapitalization,
                focusNode: widget.focusNode ?? myFocusNode,
                onTap: () {
                  if (widget.enabled &&
                      ((widget.autocompleteItems != null &&
                              widget.autocompleteItems!.isNotEmpty) ||
                          widget.showDropdown)) {
                    setState(() {
                      isDropdownVisible = true;
                      if (!widget.enabled) {
                        filteredAutocompleteItems = widget.autocompleteItems!;
                      }
                    });
                  }

                  if (widget.onTap != null) {
                    widget.onTap!.call();
                  }
                },
                onChanged: (value) {
                  if (value.contains(' ') &&
                      filteredAutocompleteItems.isNotEmpty) {
                    setState(() {
                      isDropdownVisible = true;
                      log("$isDropdownVisible");
                    });
                  }
                  if (widget.enabled) {
                    setState(() {
                      isDropdownVisible = true;
                      filteredAutocompleteItems = value.isEmpty
                          ? widget.autocompleteItems!
                          : widget.autocompleteItems
                                  ?.where((item) => item
                                      .toLowerCase()
                                      .contains(value.toLowerCase()))
                                  .toList() ??
                              [];
                    });
                  }
                  if (widget.onChanged != null) {
                    widget.onChanged!(value);
                  }
                },
                style: Theme.of(context).textTheme.displaySmall,
                maxLines: widget.maxLines ?? 1,
                maxLength: widget.maxLength,
                enabled: widget.enabled,
                obscureText: widget.obscureText,
                controller: widget.controller,
                keyboardType: widget.inputType ?? TextInputType.name,
                decoration: InputDecoration(
                    alignLabelWithHint:
                        true, // This is the key part! // Keeps label on top
                    counter: const SizedBox.shrink(),
                    suffixIcon: widget.suffixIcon ??
                        (isDropdownVisible &&
                                filteredAutocompleteItems.isNotEmpty
                            ? IconButton(
                                onPressed: () {
                                  setState(() {
                                    isDropdownVisible = !isDropdownVisible;
                                  });
                                },
                                icon: const CircleAvatar(
                                  radius: 10,
                                  child: Icon(
                                    Icons.keyboard_arrow_up_outlined,
                                    size: 15,
                                  ),
                                ),
                              )
                            : null),
                    prefixIcon: widget.prefixIcon,
                    focusedBorder: widget.border ??
                        OutlineInputBorder(
                          borderRadius: kBorderRadius10,
                          borderSide:  BorderSide(color:widget.borderColor?? kneon),
                        ),
                    filled: true,
                    hintText: widget.hintText,
                    labelText: widget.label,
                    errorMaxLines: 3,
                    errorBorder: OutlineInputBorder(
                      borderRadius: kBorderRadius10,
                      borderSide: const BorderSide(color: kred, width: 1),
                    ),
                    enabledBorder: widget.border ??
                        OutlineInputBorder(
                          borderRadius: kBorderRadius10,
                          borderSide:
                              BorderSide(color: kGreyNormal.withOpacity(0.4)),
                        ),
                    disabledBorder: widget.border ??
                        OutlineInputBorder(
                          borderRadius: kBorderRadius10,
                          borderSide:
                              BorderSide(color: kGreyNormal.withOpacity(0.4)),
                        ),
                    border: widget.border),
                validator: (value) {
                  return ValidationTextField.validateTextField(
                      validate: widget.validate,
                      labelText: widget.label??'',
                      value: value);
                }),
          ),
          if (isDropdownVisible && filteredAutocompleteItems.isNotEmpty)
            AnimatedContainer(
              duration: const Duration(milliseconds: 300),
              padding: isDropdownVisible && filteredAutocompleteItems.isNotEmpty
                  ? const EdgeInsets.only(
                      left: 10, right: 10, bottom: 10, top: 5)
                  : null,
              margin: const EdgeInsets.only(bottom: 5),
              decoration: BoxDecoration(
                  borderRadius: kBorderRadius10,
                  border: const Border(
                      bottom: BorderSide(color: kblack, width: 0.1),
                      left: BorderSide(color: kblack, width: 0.1),
                      right: BorderSide(color: kblack, width: 0.1))),
              child: ListView.separated(
                separatorBuilder: (context, index) => const Divider(
                  color: kGreyNormal,
                  thickness: 0,
                ),
                scrollDirection: Axis.vertical,
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                itemCount: filteredAutocompleteItems.length,
                itemBuilder: (context, index) {
                  return GestureDetector(
                    onTap: () {
                      setState(() {
                        widget.controller?.text =
                            filteredAutocompleteItems[index];
                        filteredAutocompleteItems = [];
                        if (widget.enabled) {
                          myFocusNode.requestFocus();
                        }
                      });
                      if (widget.onDropDownSelection != null) {
                        widget.onDropDownSelection!(widget.controller!.text);
                      }
                    },
                    child: Padding(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 5, vertical: 3),
                      child: Text(filteredAutocompleteItems[index],
                          style: Theme.of(context).textTheme.displaySmall),
                    ),
                  );
                },
              ),
            ),
        ],
      ),
    );
  }

  // showPopUpMenue(context, TapDownDetails details) async {
  //   // Get the position of the tapped widget
  //   final RenderBox renderBox = context.findRenderObject() as RenderBox;
  //   final Offset offset = renderBox.localToGlobal(details.globalPosition);

  //   // Show the menu at the position of the tap
  //   final result = await showMenu<String>(
  //       context: context,
  //       position: RelativeRect.fromLTRB(
  //         offset.dx, // Left
  //         offset.dy, // Top
  //         MediaQuery.of(context).size.width - offset.dx, // Right
  //         MediaQuery.of(context).size.height - offset.dy,
  //       ), // Bottom
  //       items: List.generate(filteredAutocompleteItems.length, (index) {
  //         return PopupMenuItem<String>(
  //           value: filteredAutocompleteItems[index],
  //           child: Text(filteredAutocompleteItems[index]),
  //         );
  //       }));
  // }
}

class BizCardAutocompleteTextField extends StatefulWidget {
  final String label;
  final String? hintText;
  final TextEditingController? controller;
  final TextInputType? inputType;
  final bool obscureText;
  final bool showDropdown;
  final bool showDropdownOnTap;
  final bool enabled;
  final bool doAutoFill;
  final int? maxLength;
  final int? maxLines;
  final Widget? prefixIcon;
  final Widget? suffixIcon;
  final Color? hintColor;
  final Function(String value)? onChanged;
  final VoidCallback? onTap;
  final Function(String value)? onDropDownSelection;
  final FocusNode? focusNode;
  final UnderlineInputBorder? border;
  final List<String>? autocompleteItems;
  final Validate validate;
  final TextCapitalization textCapitalization;
  final AutovalidateMode? autoValidateMode;
  final List<TextInputFormatter>? inputFormatters;

  const BizCardAutocompleteTextField({
    this.autoValidateMode,
    this.border,
    Key? key,
    this.doAutoFill = true,
    this.showDropdown = false,
    this.textCapitalization = TextCapitalization.none,
    this.enabled = true,
    this.showDropdownOnTap = false,
    this.validate = Validate.none,
    this.onDropDownSelection,
    required this.label,
    this.controller,
    this.inputType,
    this.obscureText = false,
    this.maxLength,
    this.maxLines,
    this.prefixIcon,
    this.suffixIcon,
    this.hintColor,
    this.onChanged,
    this.onTap,
    this.focusNode,
    this.autocompleteItems,
    this.hintText,
    this.inputFormatters,
  }) : super(key: key);

  @override
  _BizCardAutocompleteTextFieldState createState() =>
      _BizCardAutocompleteTextFieldState();
}

class _BizCardAutocompleteTextFieldState
    extends State<BizCardAutocompleteTextField> {
  List<String> filteredAutocompleteItems = [];
  bool isDropdownVisible = false;

  List<String> convertListToLowercaseExceptFirst(List<String> inputList) {
    List<String> result = [];
    for (String str in inputList) {
      if (str.isNotEmpty) {
        result.add(
            str.substring(0, 1).toUpperCase() + str.substring(1).toLowerCase());
      } else {
        result.add(str.toLowerCase());
      }
    }
    return result;
  }

  @override
  void initState() {
    if (widget.doAutoFill) {
      if (widget.autocompleteItems != null &&
          widget.autocompleteItems!.isNotEmpty) {
        filteredAutocompleteItems =
            convertListToLowercaseExceptFirst(widget.autocompleteItems!);
      }
      if (widget.autocompleteItems != null &&
          widget.autocompleteItems!.length == 1 &&
          widget.controller!.text == '') {
        widget.controller!.text = widget.autocompleteItems![0];
      }
    }
    super.initState();
  }

  FocusNode myFocusNode = FocusNode();

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(top: 5, bottom: 5),
      child: Column(
        children: [
          GestureDetector(
            onTapDown: (details) {
              if ((widget.autocompleteItems != null &&
                      widget.autocompleteItems!.isNotEmpty) ||
                  widget.showDropdown) {
                if (!widget.enabled && isDropdownVisible) {
                  setState(() {
                    isDropdownVisible = !isDropdownVisible;
                    // if (isDropdownVisible) {
                    //   showPopUpMenue(context, details);
                    // }
                  });
                } else {
                  setState(() {
                    isDropdownVisible = true;
                    if (!widget.enabled) {
                      filteredAutocompleteItems = widget.autocompleteItems!;
                    }
                    // showPopUpMenue(context, details);
                  });
                }
              }
              if (widget.onTap != null) {
                widget.onTap!.call();
              }
            },
            child: TextFormField(
                inputFormatters: widget.inputFormatters,
                autovalidateMode: widget.autoValidateMode,
                // buildCounter: (context, {int currentLength,bool isFocused,int? maxLength}) =>SizedBox.shrink() ,
                textCapitalization: widget.textCapitalization,
                focusNode: widget.focusNode ?? myFocusNode,
                onTap: () {
                  if (widget.enabled &&
                      ((widget.autocompleteItems != null &&
                              widget.autocompleteItems!.isNotEmpty) ||
                          widget.showDropdown)) {
                    setState(() {
                      isDropdownVisible = true;
                      if (!widget.enabled) {
                        filteredAutocompleteItems = widget.autocompleteItems!;
                      }
                    });
                  }

                  if (widget.onTap != null) {
                    widget.onTap!.call();
                  }
                },
                onChanged: (value) {
                  if (value.contains(' ') &&
                      filteredAutocompleteItems.isNotEmpty) {
                    setState(() {
                      isDropdownVisible = true;
                      log("$isDropdownVisible");
                    });
                  }
                  if (widget.enabled) {
                    setState(() {
                      isDropdownVisible = true;
                      filteredAutocompleteItems = value.isEmpty
                          ? widget.autocompleteItems!
                          : widget.autocompleteItems
                                  ?.where((item) => item
                                      .toLowerCase()
                                      .contains(value.toLowerCase()))
                                  .toList() ??
                              [];
                    });
                  }
                  if (widget.onChanged != null) {
                    widget.onChanged!(value);
                  }
                },
                style: Theme.of(context).textTheme.displaySmall,
                maxLines: widget.maxLines ?? 1,
                maxLength: widget.maxLength,
                enabled: widget.enabled,
                obscureText: widget.obscureText,
                controller: widget.controller,
                keyboardType: widget.inputType ?? TextInputType.name,
                decoration: InputDecoration(
                    counter: const SizedBox.shrink(),
                    suffixIcon: widget.suffixIcon ??
                        (isDropdownVisible &&
                                filteredAutocompleteItems.isNotEmpty
                            ? IconButton(
                                onPressed: () {
                                  setState(() {
                                    isDropdownVisible = !isDropdownVisible;
                                  });
                                },
                                icon: const CircleAvatar(
                                  radius: 10,
                                  child: Icon(
                                    Icons.keyboard_arrow_up_outlined,
                                    size: 15,
                                  ),
                                ),
                              )
                            : null),
                    prefixIcon: widget.prefixIcon,
                    focusedBorder: widget.border ??
                        OutlineInputBorder(
                          borderRadius: kBorderRadius10,
                          borderSide: const BorderSide(color: kneon),
                        ),
                    filled: true,
                    hintText: widget.hintText,
                    labelText: widget.label,
                    errorMaxLines: 3,
                    errorBorder: OutlineInputBorder(
                      borderRadius: kBorderRadius10,
                      borderSide: const BorderSide(color: kred, width: 1),
                    ),
                    enabledBorder: widget.border ??
                        OutlineInputBorder(
                          borderRadius: kBorderRadius10,
                          borderSide:
                              BorderSide(color: kGreyNormal.withOpacity(0.4)),
                        ),
                    disabledBorder: widget.border ??
                        OutlineInputBorder(
                          borderRadius: kBorderRadius10,
                          borderSide:
                              BorderSide(color: kGreyNormal.withOpacity(0.4)),
                        ),
                    border: widget.border),
                validator: (value) {
                  return ValidationTextField.validateTextField(
                      validate: widget.validate,
                      labelText: widget.label,
                      value: value);
                }),
          ),
          if (isDropdownVisible && filteredAutocompleteItems.isNotEmpty)
            AnimatedContainer(
              duration: const Duration(milliseconds: 300),
              padding: isDropdownVisible && filteredAutocompleteItems.isNotEmpty
                  ? const EdgeInsets.only(
                      left: 10, right: 10, bottom: 10, top: 5)
                  : null,
              margin: const EdgeInsets.only(bottom: 5),
              decoration: BoxDecoration(
                  borderRadius: kBorderRadius10,
                  border: const Border(
                      bottom: BorderSide(color: kblack, width: 0.1),
                      left: BorderSide(color: kblack, width: 0.1),
                      right: BorderSide(color: kblack, width: 0.1))),
              child: ListView.separated(
                separatorBuilder: (context, index) => const Divider(
                  color: kGreyNormal,
                  thickness: 0,
                ),
                scrollDirection: Axis.vertical,
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                itemCount: filteredAutocompleteItems.length,
                itemBuilder: (context, index) {
                  return GestureDetector(
                    onTap: () {
                      setState(() {
                        widget.controller?.text =
                            filteredAutocompleteItems[index];
                        filteredAutocompleteItems = [];
                        if (widget.enabled) {
                          myFocusNode.requestFocus();
                        }
                      });
                      if (widget.onDropDownSelection != null) {
                        widget.onDropDownSelection!(widget.controller!.text);
                      }
                    },
                    child: Padding(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 5, vertical: 3),
                      child: Text(filteredAutocompleteItems[index],
                          style: Theme.of(context).textTheme.displaySmall),
                    ),
                  );
                },
              ),
            ),
        ],
      ),
    );
  }

  // showPopUpMenue(context, TapDownDetails details) async {
  //   // Get the position of the tapped widget
  //   final RenderBox renderBox = context.findRenderObject() as RenderBox;
  //   final Offset offset = renderBox.localToGlobal(details.globalPosition);

  //   // Show the menu at the position of the tap
  //   final result = await showMenu<String>(
  //       context: context,
  //       position: RelativeRect.fromLTRB(
  //         offset.dx, // Left
  //         offset.dy, // Top
  //         MediaQuery.of(context).size.width - offset.dx, // Right
  //         MediaQuery.of(context).size.height - offset.dy,
  //       ), // Bottom
  //       items: List.generate(filteredAutocompleteItems.length, (index) {
  //         return PopupMenuItem<String>(
  //           value: filteredAutocompleteItems[index],
  //           child: Text(filteredAutocompleteItems[index]),
  //         );
  //       }));
  // }
}
