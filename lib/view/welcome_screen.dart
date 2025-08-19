import 'package:christian_dating_app/constants/app_colors.dart';
import 'package:christian_dating_app/routes.dart';
import 'package:christian_dating_app/widgets/primary_button.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class WelcomeScreen extends StatefulWidget {
  const WelcomeScreen({super.key});

  @override
  State<WelcomeScreen> createState() => _WelcomeScreenState();
}

class _WelcomeScreenState extends State<WelcomeScreen> {
  Widget _welcomePointWidget({
    required String image,
    required String title,
    required String details,
  }) {
    return Container(
      width: double.infinity,
      margin: EdgeInsets.only(bottom: 18.h),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: EdgeInsets.only(top: 4.h),
            child: Image.asset(image, width: 24.w, height: 24.w),
          ),
          SizedBox(width: 12.w),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: TextStyle(
                    color: AppColors.text,
                    fontSize: 16.sp,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                SizedBox(height: 8.h),
                Text(
                  details,
                  style: TextStyle(color: AppColors.hintText, fontSize: 14.sp),
                ),
              ],
            ),
          ),
        ],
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
        padding: EdgeInsets.symmetric(horizontal: 20.w),
        child: Column(
          children: [
            SafeArea(bottom: false, child: SizedBox(height: 36.h)),
            Container(
              width: 0.7.sw,
              child: RichText(
                textAlign: TextAlign.center,
                text: TextSpan(
                  children: [
                    WidgetSpan(
                      child: Image.asset(
                        'assets/images/welcome_screen/bird.png',
                        width: 28.w,
                        height: 28.w,
                      ),
                    ),
                    TextSpan(
                      text: 'Welcome to Convenant Hearts',
                      style: TextStyle(
                        color: AppColors.text,
                        fontSize: 24.sp,
                        fontWeight: FontWeight.w600,
                        height: 1.5,
                      ),
                    ),
                  ],
                ),
              ),
            ),
            SizedBox(height: 18.h),
            Text(
              'Date with purpose. Love with God at center. Here\'s how to start your journey with wisdom',
              style: TextStyle(color: AppColors.hintText, fontSize: 14.sp),
              textAlign: TextAlign.center,
            ),
            SizedBox(height: 36.h),
            _welcomePointWidget(
              image: 'assets/images/welcome_screen/bulb.png',
              title: 'Explore Intentionally',
              details: 'Browse profiles prayerfully, not passively.',
            ),
            _welcomePointWidget(
              image: 'assets/images/welcome_screen/settings.png',
              title: 'Use Your Tools',
              details:
                  'Share scriptures, ask meaningful questions, and activate Date-Ready Mode.',
            ),
            _welcomePointWidget(
              image: 'assets/images/welcome_screen/shield.png',
              title: 'Protect Your Heart',
              details:
                  'Choose communication badges that reflect your intentions.',
            ),
            _welcomePointWidget(
              image: 'assets/images/welcome_screen/prayer.png',
              title: 'Build with Faith',
              details: 'Stay anchored in prayer and discernment.',
            ),
            SizedBox(height: 72.h),
            SafeArea(
              child: PrimaryButton(
                text: 'Begin your journey',
                onTap: () {
                  myRoutes.push(CustomRouts.authChose);
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
