import 'package:christian_dating_app/constants/app_colors.dart';
import 'package:christian_dating_app/widgets/primary_app_bar.dart';
import 'package:christian_dating_app/widgets/primary_button.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';

class SubscriptionScreen extends StatefulWidget {
  const SubscriptionScreen({super.key});

  @override
  State<SubscriptionScreen> createState() => _SubscriptionScreenState();
}

class _SubscriptionScreenState extends State<SubscriptionScreen> {
  String? _selectedPackage;

  Widget _subscriptionWidget({
    required String name,
    required String type,
    required double price,
    required String details,
    required double height,
  }) {
    return GestureDetector(
      onTap: () {
        setState(() {
          _selectedPackage = name;
        });
      },
      child: Container(
        width: 224.w,
        height: height,
        decoration: BoxDecoration(
          color: AppColors.containerBg,
          borderRadius: BorderRadius.circular(12.r),
          border: _selectedPackage == name
              ? Border.all(color: AppColors.primary)
              : null,
          boxShadow: [
            BoxShadow(
              color: Color(0xff242424).withValues(alpha: 0.1),
              blurRadius: 20.w,
            ),
          ],
        ),
        margin: EdgeInsets.only(right: 18.w, top: 24.h, bottom: 24.h),
        padding: EdgeInsets.symmetric(horizontal: 18.w, vertical: 24.w),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              name,
              style: TextStyle(
                color: AppColors.text,
                fontSize: 14.sp,
                fontWeight: FontWeight.w500,
              ),
            ),
            SizedBox(height: 6.h),
            Text(
              '\$$price/$type',
              style: TextStyle(
                color: AppColors.text,
                fontSize: 18.sp,
                fontWeight: FontWeight.w600,
              ),
            ),
            SizedBox(height: 18.h),
            Text(
              details,
              style: TextStyle(
                color: AppColors.text,
                fontSize: 13.sp,
                height: 1.5,
              ),
              textAlign: TextAlign.center,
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
        child: Column(
          children: [
            PrimaryAppBar(
              title: 'Chose Your Plan',
              padding: EdgeInsets.only(
                left: 20.w,
                right: 20.w,
                top: 12.h,
                bottom: 18.h,
              ),
            ),
            Container(
              width: double.infinity,
              padding: EdgeInsets.all(24.w),
              margin: EdgeInsets.symmetric(horizontal: 20.w),
              decoration: BoxDecoration(
                color: AppColors.primary,
                borderRadius: BorderRadius.circular(12.w),
              ),
              child: Column(
                children: [
                  SvgPicture.asset(
                    'assets/icons/crown.svg',
                    width: 36.w,
                    height: 36.w,
                    color: AppColors.white,
                  ),
                  SizedBox(height: 12.h),
                  Text(
                    'Find Your Perfect Match',
                    style: TextStyle(
                      color: AppColors.white,
                      fontSize: 18.sp,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  SizedBox(height: 6.h),
                  SizedBox(
                    width: .6.sw,
                    child: Text(
                      'Upgrade for the best dating experience',
                      style: TextStyle(color: AppColors.white, fontSize: 14.sp),
                      textAlign: TextAlign.center,
                    ),
                  ),
                ],
              ),
            ),
            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(
                children: [
                  SizedBox(width: 20.w),
                  _subscriptionWidget(
                    name: 'Starter',
                    price: 9.99,
                    type: 'month',
                    details:
                        'Perfect for beginner, try this option to get to know the app better.',
                    height: 212.h,
                  ),
                  _subscriptionWidget(
                    name: 'Standard',
                    price: 49.99,
                    type: '6 month',
                    details:
                        'For users who are more comfortable with our service, also get a discount 😉',
                    height: 248.h,
                  ),
                  _subscriptionWidget(
                    height: 212.h,
                    name: 'Premium',
                    price: 90.99,
                    type: 'year',
                    details:
                        'For our most committed users, And also the most amount of discount.',
                  ),
                  SizedBox(width: 20.w),
                ],
              ),
            ),
            SizedBox(height: 36.h),
            PrimaryButton(text: 'Upgrade & Connect', width: 1.sw - 40.w),
            SizedBox(height: 36.h),
          ],
        ),
      ),
    );
  }
}
