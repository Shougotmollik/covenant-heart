import '../../core/constants/app_colors.dart';
import 'package:christian_dating_app/widgets/primary_app_bar.dart';
import 'package:christian_dating_app/widgets/primary_button.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';

class SubscriptionModel {
  final String title;
  final double price;
  final List<SubscriptionFeature> features;

  SubscriptionModel({
    required this.title,
    required this.price,
    required this.features,
  });
}

class SubscriptionFeature {
  final String title;
  final bool isActive;

  SubscriptionFeature({required this.title, required this.isActive});
}

class SubscriptionScreen extends StatefulWidget {
  const SubscriptionScreen({super.key});

  @override
  State<SubscriptionScreen> createState() => _SubscriptionScreenState();
}

class _SubscriptionScreenState extends State<SubscriptionScreen> {
  final List<SubscriptionModel> _subscriptionPackages = [
    SubscriptionModel(
      title: 'Starter',
      price: 9.99,
      features: [
        SubscriptionFeature(title: 'Unlimited Likes', isActive: true),
        SubscriptionFeature(title: 'See who Liked You', isActive: false),
        SubscriptionFeature(title: 'Read Receipts', isActive: false),
        SubscriptionFeature(title: 'Advance Filters', isActive: false),
        SubscriptionFeature(title: 'Premium features', isActive: false),
      ],
    ),

    SubscriptionModel(
      title: 'Standard',
      price: 19.99,
      features: [
        SubscriptionFeature(title: 'Unlimited Likes', isActive: true),
        SubscriptionFeature(title: 'See who Liked You', isActive: true),
        SubscriptionFeature(title: 'Read Receipts', isActive: true),
        SubscriptionFeature(title: 'Advance Filters', isActive: true),
        SubscriptionFeature(title: 'Premium features', isActive: false),
      ],
    ),
    SubscriptionModel(
      title: 'Premium',
      price: 49.99,
      features: [
        SubscriptionFeature(title: 'Unlimited Likes', isActive: true),
        SubscriptionFeature(title: 'See who Liked You', isActive: true),
        SubscriptionFeature(title: 'Read Receipts', isActive: true),
        SubscriptionFeature(title: 'Advance Filters', isActive: true),
        SubscriptionFeature(title: 'Premium features', isActive: true),
      ],
    ),
    SubscriptionModel(
      title: 'Covenant Plus',
      price: 90.99,
      features: [
        SubscriptionFeature(title: 'Everything in premium', isActive: true),
        SubscriptionFeature(title: 'Priority support', isActive: true),
        SubscriptionFeature(
          title: 'Early access to new features',
          isActive: true,
        ),
        SubscriptionFeature(title: 'Boosted visibility', isActive: true),
      ],
    ),
  ];

  Widget _subscriptionCardWidget(SubscriptionModel package) {
    return Container(
      width: 224.w,
      height: 250.h,
      decoration: BoxDecoration(
        color: AppColors.containerBg,
        borderRadius: BorderRadius.circular(12.r),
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
        mainAxisAlignment: MainAxisAlignment.start,
        children: [
          Text(
            package.title,
            style: TextStyle(
              color: AppColors.text,
              fontSize: 14.sp,
              fontWeight: FontWeight.w500,
            ),
          ),
          SizedBox(height: 6.h),
          Text(
            '\$${package.price}/month',
            style: TextStyle(
              color: AppColors.text,
              fontSize: 18.sp,
              fontWeight: FontWeight.w600,
            ),
          ),
          SizedBox(height: 10.h),
          Expanded(
            child: Column(
              spacing: 10,
              children: [
                ...package.features.map((item) {
                  return Row(
                    children: [
                      Icon(
                        item.isActive ? Icons.check_circle : Icons.cancel,
                        color: item.isActive == true
                            ? Colors.black
                            : Colors.black,
                        size: 16.w,
                      ),
                      SizedBox(width: 8.w),
                      Expanded(
                        child: Text(
                          item.title,
                          style: TextStyle(
                            color: AppColors.text,
                            fontSize: 13.sp,
                          ),
                        ),
                      ),
                    ],
                  );
                }).toList(),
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
        child: Column(
          spacing: 20.h,
          children: [
            PrimaryAppBar(
              title: 'Choose Your Plan',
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
                  ..._subscriptionPackages
                      .map(_subscriptionCardWidget)
                      .toList(),
                ],
              ),
            ),
            PrimaryButton(text: 'Upgrade & Connect', width: 1.sw - 40.w),
          ],
        ),
      ),
    );
  }
}
