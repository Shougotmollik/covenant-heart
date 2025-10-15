import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../core/constants/app_colors.dart';

class InputFieldVTwo extends StatefulWidget {
  final String hintText;
  final TextEditingController controller;
  final bool isPasswordField;
  final String? error;
  final String? title;

  final VoidCallback? onTap;
   final bool readOnly;
  final bool optional;
  final Color? fillColor;
  final int? minLines;
  final int? maxLines;
  final InputBorder? border;

  const InputFieldVTwo({
    super.key,
    required this.hintText,
    required this.controller,
    this.isPasswordField = false,
    this.optional = false,
    this.readOnly = false,
    this.border,
    this.error,
    this.onTap,
    this.title,
    this.fillColor,
    this.minLines,
    this.maxLines = 1,
  });

  @override
  State<InputFieldVTwo> createState() => _InputFieldVTwoState();
}

class _InputFieldVTwoState extends State<InputFieldVTwo> {
  final FocusNode _focusNode = FocusNode();
  final TextEditingController _controller = TextEditingController();

  bool _hasFocus = false;
  @override
  void initState() {
    super.initState();

    setState(() {
      _obscureText = widget.isPasswordField;
    });

    _focusNode.addListener(() {
      setState(() {
        _hasFocus = _focusNode.hasFocus;
      });
    });
  }

  late final _border =
      widget.border ??
      OutlineInputBorder(
        gapPadding: 4,
        borderSide: BorderSide(color: AppColors.border, width: 1),
        borderRadius: BorderRadius.circular(8.r),
      );

  @override
  void dispose() {
    _focusNode.dispose();
    _controller.dispose();
    super.dispose();
  }

  bool _obscureText = false;

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (widget.title != null)
        Padding(
            padding: EdgeInsets.only(bottom: 8.h),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.end,
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                Text(
                  widget.title!,
                  style: TextStyle(
                    color: AppColors.text,
                    fontSize: 16.sp,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                if (widget.optional)
                  Text(
                    ' (Optional)',
                    style: TextStyle(
                      color: AppColors.hintText,
                      fontSize: 14.sp,
                      fontWeight: FontWeight.w400,
                    ),
                  ),
              ],
            ),
          ),
        Stack(
          alignment: Alignment.topRight,
          children: [
            TextField(
              readOnly:  widget.readOnly,
              cursorColor: AppColors.text,
              obscureText: _obscureText,
              focusNode: _focusNode,
              controller: widget.controller,
              minLines: widget.minLines,
              maxLines: widget.maxLines,
              onTap:  widget.onTap,
              decoration: InputDecoration(
                alignLabelWithHint: true,
                isDense: true,
                errorText: widget.error,
                errorBorder: OutlineInputBorder(
                  borderSide: BorderSide(
                    color: Theme.of(context).colorScheme.error,
                    width: 1,
                  ),
                ),
                contentPadding: const EdgeInsets.symmetric(
                  horizontal: 18,
                  vertical: 16,
                ),
                hintText: _hasFocus ? '' : widget.hintText,
                border: _border,
                focusedBorder: _border,
                labelText: widget.hintText,
                floatingLabelBehavior: FloatingLabelBehavior.never,
                enabledBorder: _border,
                labelStyle: TextStyle(
                  color: AppColors.hintText,
                  fontSize: 16.sp,
                ),
                hintStyle: TextStyle(
                  color: AppColors.hintText,
                  fontSize: 12.sp,
                ),
              ),
              style: TextStyle(color: AppColors.text, fontSize: 12.sp),
            ),
            if (widget.isPasswordField)
              Padding(
                padding: const EdgeInsets.only(top: 6, right: 6),
                child: IconButton(
                  onPressed: () {
                    setState(() {
                      _obscureText = !_obscureText;
                    });
                  },
                  icon: Icon(
                    _obscureText
                        ? Icons.remove_red_eye_outlined
                        : Icons.visibility_off_outlined,
                    color: AppColors.hintText,
                  ),
                ),
              ),
          ],
        ),
      ],
    );
  }
}
