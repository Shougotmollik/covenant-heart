import '../../core/constants/app_colors.dart';
import 'package:christian_dating_app/widgets/primary_app_bar.dart';
import 'package:christian_dating_app/widgets/primary_button.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';

class SubscriptionModel {
  final String title;
  final double price;
  final String period;
  final List<SubscriptionFeature> features;

  SubscriptionModel({
    required this.title,
    required this.price,
    required this.period,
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
  int? _selectedIndex;

  final List<SubscriptionModel> _subscriptionPackages = [
    SubscriptionModel(
      title: 'Purpose',
      price: 9.99,
      period: 'month',
      features: [
        SubscriptionFeature(title: 'Unlimited Likes', isActive: true),
        SubscriptionFeature(title: 'See Who Liked You', isActive: true),
        SubscriptionFeature(title: 'Read Receipts', isActive: true),
        SubscriptionFeature(title: 'Advanced Filters', isActive: true),
      ],
    ),

    SubscriptionModel(
      title: 'Covenant',
      price: 19.99,
      period: 'month',
      features: [
        SubscriptionFeature(title: 'Everything in Purpose', isActive: true),
        SubscriptionFeature(title: 'Priority Visibility', isActive: true),
        SubscriptionFeature(title: 'Unlimited Messaging', isActive: true),
        SubscriptionFeature(title: 'Ad-Free Experience', isActive: true),
      ],
    ),
    SubscriptionModel(
      title: 'Premium',
      price: 49.99,
      period: '6 months',
      features: [
        SubscriptionFeature(title: 'Everything in Covenant', isActive: true),
        SubscriptionFeature(title: 'Profile Priority Boost', isActive: true),
        SubscriptionFeature(title: 'Unlimited Rewinds', isActive: true),
        SubscriptionFeature(title: 'Super Likes (5/day)', isActive: true),
      ],
    ),
    SubscriptionModel(
      title: 'Covenant Elite',
      price: 70.99,
      period: 'year',
      features: [
        SubscriptionFeature(title: 'Everything in Premium', isActive: true),
        SubscriptionFeature(title: 'Priority Support', isActive: true),
        SubscriptionFeature(
          title: 'Early Access to New Features',
          isActive: true,
        ),
        SubscriptionFeature(title: 'Boosted Visibility', isActive: true),
      ],
    ),
  ];

  Widget _subscriptionCardWidget(SubscriptionModel package, int index) {
    final isSelected = _selectedIndex == index;
    return GestureDetector(
      onTap: () {
        setState(() {
          _selectedIndex = index;
        });
      },
      child: Container(
        width: 224.w,
        decoration: BoxDecoration(
          color: isSelected
              ? AppColors.primary.withValues(alpha: 0.05)
              : AppColors.containerBg,
          borderRadius: BorderRadius.circular(12.r),
          border: Border.all(
            color: isSelected ? AppColors.primary : AppColors.border,
            width: isSelected ? 2 : 1,
          ),
          boxShadow: [
            BoxShadow(
              color: isSelected
                  ? AppColors.primary.withValues(alpha: 0.2)
                  : Color(0xff242424).withValues(alpha: 0.1),
              blurRadius: isSelected ? 24 : 20,
              spreadRadius: isSelected ? 1 : 0,
            ),
          ],
        ),
        margin: EdgeInsets.only(right: 18.w, top: 24.h, bottom: 24.h),
        padding: EdgeInsets.symmetric(horizontal: 18.w, vertical: 24.w),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            if (isSelected)
              Container(
                padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 3.h),
                margin: EdgeInsets.only(bottom: 6.h),
                decoration: BoxDecoration(
                  color: AppColors.primary,
                  borderRadius: BorderRadius.circular(20.r),
                ),
                child: Text(
                  'Selected',
                  style: TextStyle(
                    color: AppColors.white,
                    fontSize: 10.sp,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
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
              '\$${package.price}/${package.period}',
              style: TextStyle(
                color: AppColors.text,
                fontSize: 18.sp,
                fontWeight: FontWeight.w600,
              ),
            ),
            SizedBox(height: 10.h),
            ...package.features.map((item) {
              return Padding(
                padding: EdgeInsets.only(bottom: 10.h),
                child: Row(
                  children: [
                    Icon(
                      Icons.check_circle,
                      color: AppColors.primary,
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
                ),
              );
            }).toList(),
          ],
        ),
      ),
    );
  }

  void _showUpgradeBottomSheet() {
    final selectedPlan = _subscriptionPackages[_selectedIndex!];
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20.r)),
      ),
      builder: (context) {
        return Container(
          width: double.infinity,
          padding: EdgeInsets.symmetric(horizontal: 24.w, vertical: 20.h),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Center(
                child: Container(
                  width: 40.w,
                  height: 4.h,
                  decoration: BoxDecoration(
                    color: AppColors.border,
                    borderRadius: BorderRadius.circular(2.r),
                  ),
                ),
              ),
              SizedBox(height: 20.h),
              Text(
                'Confirm Upgrade',
                style: TextStyle(
                  fontSize: 20.sp,
                  fontWeight: FontWeight.w600,
                  color: AppColors.text,
                ),
              ),
              SizedBox(height: 20.h),
              Container(
                width: double.infinity,
                padding: EdgeInsets.all(16.w),
                decoration: BoxDecoration(
                  color: AppColors.primary.withValues(alpha: 0.05),
                  borderRadius: BorderRadius.circular(12.r),
                  border: Border.all(
                    color: AppColors.primary.withValues(alpha: 0.3),
                  ),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          selectedPlan.title,
                          style: TextStyle(
                            fontSize: 16.sp,
                            fontWeight: FontWeight.w600,
                            color: AppColors.text,
                          ),
                        ),
                        Text(
                          '\$${selectedPlan.price}',
                          style: TextStyle(
                            fontSize: 16.sp,
                            fontWeight: FontWeight.w600,
                            color: AppColors.primary,
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: 4.h),
                    Text(
                      'Billed every ${selectedPlan.period}',
                      style: TextStyle(
                        fontSize: 13.sp,
                        color: AppColors.textDeemed,
                      ),
                    ),
                    SizedBox(height: 12.h),
                    Divider(color: AppColors.border, height: 1),
                    SizedBox(height: 12.h),
                    ...selectedPlan.features.map(
                      (f) => Padding(
                        padding: EdgeInsets.only(bottom: 6.h),
                        child: Row(
                          children: [
                            Icon(
                              Icons.check_circle,
                              size: 14.w,
                              color: AppColors.primary,
                            ),
                            SizedBox(width: 8.w),
                            Expanded(
                              child: Text(
                                f.title,
                                style: TextStyle(
                                  fontSize: 13.sp,
                                  color: AppColors.text,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              SizedBox(height: 16.h),
              Text(
                'By upgrading, you agree to our Terms of Service and Privacy Policy. You can cancel anytime from your account settings.',
                style: TextStyle(
                  fontSize: 12.sp,
                  color: AppColors.textDeemed,
                  height: 1.5,
                ),
              ),
              SizedBox(height: 24.h),
              PrimaryButton(
                text: 'Confirm & Pay \$${selectedPlan.price}',
                width: double.infinity,
                onTap: () {
                  Navigator.pop(context);
                  _processPayment(selectedPlan);
                },
              ),
              SizedBox(height: 12.h),
              PrimaryButton(
                text: 'Cancel',
                width: double.infinity,
                backgroundColor: AppColors.containerBgSecondary,
                textStyle: TextStyle(
                  color: AppColors.text,
                  fontSize: 16.sp,
                  fontWeight: FontWeight.w500,
                ),
                onTap: () => Navigator.pop(context),
              ),
              SizedBox(height: MediaQuery.of(context).viewInsets.bottom),
            ],
          ),
        );
      },
    );
  }

  void _processPayment(SubscriptionModel plan) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Processing ${plan.title} plan subscription...'),
        backgroundColor: AppColors.primary,
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8.r)),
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
            SizedBox(height: 20.h),
            SizedBox(
              height: 320.h,
              child: SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                padding: EdgeInsets.only(left: 20.w),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    ..._subscriptionPackages
                        .asMap()
                        .entries
                        .map(
                          (entry) =>
                              _subscriptionCardWidget(entry.value, entry.key),
                        )
                        .toList(),
                  ],
                ),
              ),
            ),
            const Spacer(),
            SafeArea(
              child: Padding(
                padding: EdgeInsets.symmetric(horizontal: 20.w),
                child: PrimaryButton(
                  text: _selectedIndex != null
                      ? 'Upgrade to ${_subscriptionPackages[_selectedIndex!].title}'
                      : 'Select a Plan',
                  width: 1.sw - 40.w,
                  onTap: _selectedIndex != null
                      ? _showUpgradeBottomSheet
                      : null,
                  backgroundColor: _selectedIndex != null
                      ? AppColors.primary
                      : AppColors.deselected,
                ),
              ),
            ),
            SizedBox(height: 12.h),
          ],
        ),
      ),
    );
  }
}
