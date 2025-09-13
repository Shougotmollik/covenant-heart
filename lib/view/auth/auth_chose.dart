import '../../core/constants/app_colors.dart';
import '../../core/constants/app_colors.dart';
import 'package:christian_dating_app/routes.dart';
import 'package:christian_dating_app/widgets/primary_button.dart';
import 'package:christian_dating_app/widgets/secondary_button.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';

class AuthChoseScreen extends StatefulWidget {
  const AuthChoseScreen({super.key});

  @override
  State<AuthChoseScreen> createState() => _AuthChoseScreenState();
}

class _AuthChoseScreenState extends State<AuthChoseScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        width: double.infinity,
        height: double.infinity,
        color: AppColors.surface,
        padding: EdgeInsets.symmetric(horizontal: 20.w),
        child: Center(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              SvgPicture.asset('assets/icons/logo.svg', width: 0.65.sw),
              SizedBox(height: 12.h),
              Text(
                'Covenant Hearts Dating',
                style: TextStyle(
                  color: AppColors.text,
                  fontSize: 24.sp,
                  fontWeight: FontWeight.w600,
                ),
              ),
              SizedBox(height: 12.h),
              Text(
                'Find your match with heart and soul, a safe space where true love grows. Step into intentional love rooted in faith.',
                style: TextStyle(color: AppColors.hintText, fontSize: 14.sp),
                textAlign: TextAlign.center,
              ),
              SizedBox(height: 48.h),
              PrimaryButton(
                text: 'Sign In',
                onTap: () {
                  myRoutes.push(CustomRouts.signIn);
                },
              ),
              SizedBox(height: 18.h),
              SecondaryButton(
                text: 'Sign Up',
                onTap: () {
                  myRoutes.push(CustomRouts.signUp);
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
