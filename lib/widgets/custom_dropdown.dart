import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import '../core/constants/app_colors.dart';

class CustomDropDown extends StatefulWidget {
  final String? title;
  final String? selectedOption;
  final double? height;
  final EdgeInsetsGeometry? padding;
  final Color? iconColor;
  final Color? fillColor;
  final Color? borderColor;
  final List<String> options;
  final void Function(String?) onChanged;
  final String? Function(String?) validator;
  final Color? dropdownColor;
  final TextStyle? optionTextStyle;
  final Widget? icon;
  final Widget? hintText;
  final String? errorText;

  const CustomDropDown({
    super.key,
    this.title,
    this.fillColor,
    this.icon,
    this.optionTextStyle,
    this.selectedOption,
    this.height,
    this.padding,
    this.iconColor,
    required this.options,
    this.borderColor,
    required this.onChanged,
    this.dropdownColor,
    this.hintText,
    required this.validator,
    this.errorText,
  });

  @override
  State<CustomDropDown> createState() => _CustomDropDownState();
}

class _CustomDropDownState extends State<CustomDropDown> {
  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (widget.title != null)
          Padding(
            padding: EdgeInsets.only(bottom: 8.h),
            child: Text(
              widget.title!,
              style: TextStyle(
                color: AppColors.text,
                fontSize: 16.sp,
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
        DropdownButtonFormField<String>(
          isDense: true,
          icon:
              widget.icon ??
              SvgPicture.asset(
                'assets/icons/home/arrow_down.svg',
                width: 24.w,
                height: 24.w,
                color: widget.iconColor ?? AppColors.text,
              ),
          style:
              widget.optionTextStyle ??
              TextStyle(
                color: AppColors.text,
                fontSize: 14.sp,
                fontWeight: FontWeight.w400,
              ),
          value: widget.selectedOption,
          elevation: 0,
          dropdownColor: widget.dropdownColor ?? AppColors.containerBg,
          onChanged: widget.onChanged,
          decoration: InputDecoration(
            isDense: true,
            enabledBorder: OutlineInputBorder(
              borderSide: const BorderSide(color: Colors.grey),
              borderRadius: BorderRadius.circular(10),
            ),
            focusedBorder: OutlineInputBorder(
              borderSide: const BorderSide(color: Colors.grey),
              borderRadius: BorderRadius.circular(10),
            ),
            focusedErrorBorder: OutlineInputBorder(
              borderSide: const BorderSide(color: Colors.grey),
              borderRadius: BorderRadius.circular(10),
            ),
            border: OutlineInputBorder(
              borderSide: const BorderSide(color: Colors.grey),
              borderRadius: BorderRadius.circular(10),
            ),
            errorBorder: OutlineInputBorder(
              borderSide: const BorderSide(color: Colors.red),
              borderRadius: BorderRadius.circular(10),
            ),
          ),
          items: widget.options.map<DropdownMenuItem<String>>((String value) {
            return DropdownMenuItem<String>(
              alignment: Alignment.centerLeft,
              value: value,
              child: Text(
                value,
                style:
                    widget.optionTextStyle ??
                    TextStyle(
                      color: AppColors.text,
                      fontSize: 14.sp,
                      fontWeight: FontWeight.w400,
                    ),
              ),
            );
          }).toList(),
          hint: widget.hintText,
          validator: widget.validator,
        ),
      ],
    );
  }
}
