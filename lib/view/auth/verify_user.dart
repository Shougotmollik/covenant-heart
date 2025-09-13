import 'dart:io';
import 'dart:ui' as ui;
import '../../core/constants/app_colors.dart';
import 'package:christian_dating_app/routes.dart';
import 'package:christian_dating_app/widgets/primary_app_bar.dart';
import 'package:christian_dating_app/widgets/primary_button.dart';
import 'package:dotted_border/dotted_border.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:flutter_webrtc/flutter_webrtc.dart';
import 'package:path_provider/path_provider.dart';

class VerifyUserScreen extends StatefulWidget {
  const VerifyUserScreen({super.key});

  @override
  State<VerifyUserScreen> createState() => _VerifyUserScreenState();
}

class _VerifyUserScreenState extends State<VerifyUserScreen> {
  @override
  void initState() {
    super.initState();
  }



  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Verify your identity'),
        centerTitle: true,
        backgroundColor: AppColors.surface,
        titleTextStyle: TextStyle(
          color: AppColors.text,
          fontSize: 16.sp,
          fontWeight: FontWeight.w600,
        ),
      ),
      body: Container(
        width: double.infinity,
        height: double.infinity,
        color: AppColors.surface,
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Container(
                width: double.infinity,
                margin: EdgeInsets.symmetric(horizontal: 20.w),
                padding: EdgeInsets.all(20.w),
                decoration: BoxDecoration(
                  color: AppColors.containerBg,
                  borderRadius: BorderRadius.circular(18.r),
                  boxShadow: [
                    BoxShadow(
                      color: Color(0xff242424).withValues(alpha: 0.1),
                      blurRadius: 20.w,
                    ),
                  ],
                ),
                child: Column(
                  children: [
                    Text(
                      'Take a selfie to verify your profile and help us build a community of trust.',
                      style: TextStyle(
                        color: AppColors.primary,
                        fontSize: 16.sp,
                        fontWeight: FontWeight.w500,
                        height: 1.5,
                      ),
                      textAlign: TextAlign.center,
                    ),
                    SizedBox(height: 24.h),
                    DottedBorder(
                      options: CircularDottedBorderOptions(
                        color: AppColors.primary.withValues(alpha: 0.5),
                        strokeWidth: 1,
                        dashPattern: [6, 3],
                        borderPadding: EdgeInsets.zero,
                        padding: EdgeInsets.zero,
                      ),
                      child: Container(
                        width: 164.w,
                        height: 164.w,
                        decoration: BoxDecoration(
                          color: AppColors.deselected.withValues(alpha: 0.2),
                          shape: BoxShape.circle,
                        ),
                        child: Center(
                          child: SvgPicture.asset(
                            'assets/icons/camera.svg',
                            width: 56.w,
                            height: 56.w,
                            color: AppColors.primary,
                          ),
                        ),
                      ),
                    ),
                    SizedBox(height: 36.h),
                    Text(
                      'No hats or sunglasses, make sure that your face is clearly visible',
                      style: TextStyle(
                        color: AppColors.hintText,
                        fontSize: 16.sp,
                        fontWeight: FontWeight.w500,
                        height: 1.5,
                      ),
                      textAlign: TextAlign.center,
                    ),
                    SizedBox(height: 24.h),
                    PrimaryButton(
                      text: 'Start Camera',
                      onTap: () async {},
                      leading: SvgPicture.asset(
                        'assets/icons/camera.svg',
                        width: 24.w,
                        height: 24.w,
                        color: AppColors.white,
                      ),
                    ),
                    SizedBox(height: 12.h),
                    PrimaryButton(
                      text: 'Continue',
                      onTap: () {
                        myRoutes.push(CustomRouts.uploadPhotos);
                      },
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
