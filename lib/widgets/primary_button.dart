import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:christian_dating_app/constants/app_colors.dart';

class PrimaryButton extends StatefulWidget {
  final bool loading;
  final String text;
  final void Function()? onTap;
  final bool shadow;
  final Color? backgroundColor;
  final TextStyle? textStyle;
  final double? height;
  final double? width;
  final BorderRadius? borderRadius;
  final Widget? leading;

  const PrimaryButton({
    super.key,
    this.loading = false,
    required this.text,
    this.height,
    this.width,
    this.leading,
    this.borderRadius,
    this.onTap,
    this.shadow = true,
    this.backgroundColor,
    this.textStyle,
  });

  @override
  State<PrimaryButton> createState() => _PrimaryButtonState();
}

class _PrimaryButtonState extends State<PrimaryButton> {
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        if (widget.loading) return;
        widget.onTap?.call();
      },
      child: Container(
        width: widget.width ?? double.infinity,
        height: widget.height ?? 48.h,
        decoration: BoxDecoration(
          color: widget.backgroundColor ?? AppColors.primary,

          borderRadius: widget.borderRadius ?? BorderRadius.circular(8.r),
        ),
        child: Center(
          child: widget.loading
              ? SizedBox(
                  height: 24.w,
                  child: SpinKitWave(color: AppColors.white, size: 24.w),
                )
              : Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    if (widget.leading != null)
                      Padding(
                        padding: EdgeInsets.only(right: 8.w),
                        child: widget.leading!,
                      ),
                    Text(
                      widget.text,
                      style:
                          widget.textStyle ??
                          TextStyle(
                            color: AppColors.white,
                            fontSize: 16.sp,
                            fontWeight: FontWeight.w500,
                          ),
                      textAlign: TextAlign.center,
                    ),
                  ],
                ),
        ),
      ),
    );
  }
}
