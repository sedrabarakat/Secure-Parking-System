import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../theme/colors.dart';
import '../utils/style_manager.dart';

class CustomDropdown extends StatefulWidget {
  final Map<dynamic,String> items;
  final String label;
  final Function(String value) onSelected;
  final String? currentValue;
  final IconData? suffixIcon;
  final IconData? prefixIcon;
  final String ? hintText;
  final bool readOnly;

  const CustomDropdown({required this.items,
    required this.label,
    required this.onSelected,
    this.currentValue,
    this.hintText,
    this.suffixIcon,
    this.prefixIcon,
    this.readOnly=false,
    super.key});

  @override
  State<CustomDropdown> createState() => _CustomDropdownState();
}

class _CustomDropdownState extends State<CustomDropdown> {
  @override
  void initState() {
    super.initState();
    _currentValue = widget.currentValue;
  }

  String? _currentValue;

  @override
  Widget build(BuildContext context) {
    //_currentValue ??= widget.items[0];
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
            widget.label,
            style: StyleManager.lightPoppinsStyle(
                fontSize: 14.sp, color: ColorsManager.gray
            )
        ),
        SizedBox(height: 10.h,),
        DropdownButtonFormField(
          padding: EdgeInsets.zero,
          isDense: false,
          value: _currentValue,
          hint: Text("${widget.hintText}", style: StyleManager.mediumPoppinsStyle(
            fontSize: 16.sp,color: ColorsManager.gray
          ),),
          onChanged: widget.readOnly
              ? null
              : (value) {
            if (value != null) {
              setState(() {
                _currentValue = value.toString();
              });
              widget.onSelected(value.toString());
            }
          },
          decoration: InputDecoration(
              filled: true,
              fillColor: ColorsManager.lightGray,
              border: StyleManager.withoutBorderFields(),
              suffixIcon: Icon(widget.suffixIcon),
              prefix:     Icon(widget.prefixIcon,
                color: widget.readOnly ? ColorsManager.gray :ColorsManager.primary, ),
              enabledBorder: StyleManager.withoutBorderFields(),
              focusedBorder: StyleManager.withoutBorderFields(),
              isCollapsed: true),

          // style: CAStyles.boldTextStyle.merge(TextStyle(
          //     color: ColorManager.black,
          //     fontFamily: 'SST-Arabic',
          //     fontSize: 16)),
          items:  widget.items.entries
              .map((e) =>
              DropdownMenuItem(
                value: e.key,
                child: Text(
                  e.value,
                  style: StyleManager.getLightStyle(
                      fontSize: 14, color: ColorsManager.black
                  ),
                ),
              ))
              .toList(),
        ),
      ],
    );
  }
}
