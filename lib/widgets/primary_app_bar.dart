import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:christian_dating_app/constants/app_colors.dart';

class PrimaryAppBar extends StatefulWidget {
  final EdgeInsetsGeometry? padding;
  final String title;
  final bool hasBackButton;
  final bool hasFilter;
  final void Function()? onBackTap;
  final Color? backgroundColor;
  final bool hasShadow;
  final TextAlign? titleAlign;

  const PrimaryAppBar({
    super.key,
    this.padding,
    this.titleAlign,
    required this.title,
    this.hasShadow = false,
    this.hasBackButton = true,
    this.hasFilter = false,
    this.onBackTap,
    this.backgroundColor,
  });

  @override
  State<PrimaryAppBar> createState() => _PrimaryAppBarState();
}

class _PrimaryAppBarState extends State<PrimaryAppBar> {
  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: widget.padding ?? EdgeInsets.only(top: 8.h, bottom: 18.h),
      decoration: BoxDecoration(
        color: widget.backgroundColor,
        boxShadow:
            widget.hasShadow
                ? [
                  BoxShadow(
                    color: AppColors.text.withAlpha(20),
                    blurRadius: 24,
                    spreadRadius: 0,
                    offset: Offset(4.w, 8.h),
                  ),
                ]
                : [],
      ),
      child: SafeArea(
        bottom: false,
        child: Row(
          children: [
            if (widget.hasBackButton)
              GestureDetector(
                onTap: widget.onBackTap ?? () => Navigator.pop(context),
                child: Container(
                  margin: EdgeInsets.only(right: 12.w),
                  child: const Icon(
                    Icons.arrow_back_ios_rounded,
                    size: 18,
                    color: AppColors.text,
                  ),
                ),
              ),
            Expanded(
              child: Text(
                widget.title,
                style: TextStyle(
                  color: AppColors.text,
                  fontSize: 16.sp,
                  fontWeight: FontWeight.w600,
                ),
                textAlign: widget.titleAlign,
              ),
            ),
            if (widget.hasFilter)
              GestureDetector(
                onTap: () {
                  // myRoutes.push(CustomRouts.settings);
                },
                child: Container(
                  margin: EdgeInsets.only(left: 20.w),
                  child: Center(
                    child: SvgPicture.asset(
                      'assets/icons/filter.svg',
                      width: 24.w,
                      height: 24.w,
                      color: AppColors.text,
                    ),
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}
