import 'package:christian_dating_app/core/constants/app_colors.dart';
import 'package:christian_dating_app/features/auth/presentation/provider/auth_provider.dart';
import 'package:christian_dating_app/routes.dart';
import 'package:christian_dating_app/widgets/primary_app_bar.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:provider/provider.dart';

class HelpAndInformation extends StatefulWidget {
  const HelpAndInformation({super.key});

  @override
  State<HelpAndInformation> createState() => _HelpAndInformationState();
}

class _HelpAndInformationState extends State<HelpAndInformation> {
  Widget _accountOptions({
    required String name,
    required String icon,
    VoidCallback? onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      behavior: HitTestBehavior.translucent,
      child: Container(
        width: double.infinity,
        margin: EdgeInsets.only(bottom: 12.h, left: 20.w, right: 20.w),
        padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 12.w),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(12.r),
          color: AppColors.containerBg,
          boxShadow: [
            BoxShadow(
              color: Color(0xff242424).withValues(alpha: 0.05),
              blurRadius: 20.w,
            ),
          ],
        ),
        child: Row(
          children: [
            SvgPicture.asset(icon, width: 24.w, height: 24.w),
            SizedBox(width: 12.w),
            Text(
              name,
              style: TextStyle(
                color: AppColors.text,
                fontSize: 14.sp,
                fontWeight: FontWeight.w600,
              ),
            ),
            Spacer(),
            Icon(
              Icons.arrow_forward_ios_rounded,
              size: 18.w,
              color: AppColors.hintText,
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        width: double.infinity,
        height: double.infinity,
        color: AppColors.surface,
        child: SingleChildScrollView(
          child: Column(
            children: [
              PrimaryAppBar(
                title: 'Help & Information',
                padding: EdgeInsets.only(
                  left: 20.w,
                  right: 20.w,
                  top: 12.h,
                  bottom: 18.h,
                ),
              ),
              SizedBox(height: 12.h),
              _accountOptions(
                name: 'Community Guideline',
                icon: 'assets/icons/book.svg',
                onTap: () {
                  myRoutes.push(CustomRouts.communityGuideline);
                },
              ),
              _accountOptions(
                icon: 'assets/icons/book.svg',
                name: 'Privacy Policy',
                onTap: () {
                  myRoutes.push(CustomRouts.privacyPolicy);
                },
              ),
              _accountOptions(
                icon: 'assets/icons/book.svg',
                name: 'Terms & Condition',
                onTap: () {
                  myRoutes.push(CustomRouts.termsServices);
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
