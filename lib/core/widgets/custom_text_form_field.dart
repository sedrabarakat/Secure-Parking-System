// ignore_for_file: must_be_immutable

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../theme/colors.dart';
import '../utils/app_size.dart';
import '../utils/style_manager.dart';


class CustomTextFormField extends StatefulWidget {
  CustomTextFormField(
      {super.key,
        this.textInputAction = TextInputAction.next,
        this.keyboardType = TextInputType.text,
        this.controller,
        this.prefixIconData,
        this.hintText,
        this.obscureText = false,
        this.suffixIcon = false,
        this.validator,
        this.onChanged,
        this.onTap,
        this.autofocus = false,
        this.readOnly = false,
        this.maxLine = 1,
        this.minLine = 1,
        this.fillColor = ColorsManager.lightGray,
        this.textFieldHintColor = ColorsManager.gray,
        this.helperText,
        this.filled=false,
        this.inputBorder,this.suffixIconData});

  final TextInputAction textInputAction;
  final TextInputType keyboardType;
  final TextEditingController? controller;
  final IconData? prefixIconData;
  final IconData? suffixIconData;
  final String? hintText;
  final String? helperText;
  final bool suffixIcon;
  final bool autofocus;
  final bool readOnly;
  bool obscureText;
  final String? Function(String?)? validator;
  final Function(String)? onChanged;
  final VoidCallback? onTap;
  final int? maxLine;
  final int? minLine;
  final Color? fillColor;
  final Color? textFieldHintColor;
  final bool? filled;
  final OutlineInputBorder ? inputBorder;

  @override
  State<CustomTextFormField> createState() => _CustomTextFormFieldState();
}

class _CustomTextFormFieldState extends State<CustomTextFormField> {
  void showPassword() {
    setState(() {
      widget.obscureText = !widget.obscureText;
    });
  }

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      maxLines: widget.maxLine,
      minLines: widget.minLine,
      readOnly: widget.readOnly,
      autofocus: widget.autofocus,
      validator: widget.validator ??
              (String? val) {
            if (val!.trim().isEmpty) return 'Filed is required*';
            return null;
          },
      onChanged: widget.onChanged,
      onTap: widget.onTap,
      textInputAction: widget.textInputAction,
      keyboardType: widget.keyboardType,
      obscureText: widget.obscureText,
      controller: widget.controller,
      cursorColor: ColorsManager.gray,
      style: TextStyle(
        fontSize: 15.sp,
      ),
      decoration: InputDecoration(
          helperMaxLines: 2,
          helperText: widget.helperText,
          contentPadding:
          const EdgeInsets.symmetric(horizontal: AppPadding.p12),
          border: widget.inputBorder?? StyleManager.defaultBorderFields(),
          enabledBorder:  widget.inputBorder?? StyleManager.defaultBorderFields(),
          focusedBorder:  widget.inputBorder?? StyleManager.defaultBorderFields(),
          filled: widget.filled,
          fillColor: widget.fillColor,
          hintStyle: StyleManager.mediumPoppinsStyle(
            fontSize: 15.sp, color: widget.textFieldHintColor!
          ),
          prefixIcon: widget.prefixIconData == null
              ? null
              : Icon(
            widget.prefixIconData,
            color: widget.readOnly ?ColorsManager.lightGray :ColorsManager.primary ,
            // size:  AppSize.s24,
          ),
          suffixIcon:
          (widget.suffixIconData!=null)
              ? Icon(widget.suffixIconData)
              : widget.suffixIcon
              ? IconButton(
              onPressed: () {
                showPassword();
              },
              icon: Icon(
                widget.obscureText ? CupertinoIcons.eye_slash :Icons.remove_red_eye ,
                color: !widget.obscureText
                    ? ColorsManager.black
                    : ColorsManager.primary,
              ))
              : null,
          hintText: widget.hintText),
    );
  }
}


