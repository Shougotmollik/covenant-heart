import '../../core/constants/app_colors.dart';
import 'package:christian_dating_app/features/subscription/subscription_provider.dart';
import 'package:christian_dating_app/widgets/primary_app_bar.dart';
import 'package:christian_dating_app/widgets/primary_button.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:purchases_flutter/purchases_flutter.dart';
import 'package:provider/provider.dart';

class SubscriptionModel {
  final String title;
  final double price;
  final String period;
  final List<SubscriptionFeature> features;
  final Package? revenueCatPackage;

  SubscriptionModel({
    required this.title,
    required this.price,
    required this.period,
    required this.features,
    this.revenueCatPackage,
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

  final List<SubscriptionFeature> _purposeFeatures = [
    SubscriptionFeature(title: 'Unlimited Likes', isActive: true),
    SubscriptionFeature(title: 'See Who Liked You', isActive: true),
    SubscriptionFeature(title: 'Read Receipts', isActive: true),
    SubscriptionFeature(title: 'Advanced Filters', isActive: true),
  ];

  final List<SubscriptionFeature> _covenantFeatures = [
    SubscriptionFeature(title: 'Everything in Purpose', isActive: true),
    SubscriptionFeature(title: 'Priority Visibility', isActive: true),
    SubscriptionFeature(title: 'Unlimited Messaging', isActive: true),
    SubscriptionFeature(title: 'Ad-Free Experience', isActive: true),
  ];

  final List<SubscriptionFeature> _premiumFeatures = [
    SubscriptionFeature(title: 'Everything in Covenant', isActive: true),
    SubscriptionFeature(title: 'Profile Priority Boost', isActive: true),
    SubscriptionFeature(title: 'Unlimited Rewinds', isActive: true),
    SubscriptionFeature(title: 'Super Likes (5/day)', isActive: true),
  ];

  final List<SubscriptionFeature> _eliteFeatures = [
    SubscriptionFeature(title: 'Everything in Premium', isActive: true),
    SubscriptionFeature(title: 'Priority Support', isActive: true),
    SubscriptionFeature(title: 'Early Access to New Features', isActive: true),
    SubscriptionFeature(title: 'Boosted Visibility', isActive: true),
  ];

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final provider = context.read<SubscriptionProvider>();
      provider.addListener(() {
        if (provider.userMessage.isNotEmpty && mounted) {
          ScaffoldMessenger.of(context).hideCurrentSnackBar();
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text(provider.userMessage),
              backgroundColor: provider.hasError ? Colors.orange : Colors.green,
              behavior: SnackBarBehavior.floating,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(8.r),
              ),
            ),
          );
          provider.clearUserMessage();
        }
      });
      provider.fetchOfferings();
    });
  }

  List<SubscriptionModel> _buildSubscriptionPackages(Offering? offering) {
    // Feature tiers in order from basic to premium
    final featureTiers = [
      _purposeFeatures,
      _covenantFeatures,
      _premiumFeatures,
      _eliteFeatures,
    ];

    final tierNames = [
      'Purpose Plan Monthly',
      'Covenant Plan Monthly',
      'Premium',
      'Covenant Elite Yearly',
    ];

    final tierPeriods = [
      'month',
      'month',
      '6 months',
      'year',
    ];

    if (offering == null) {
      return _getFallbackPackages();
    }

    final packages = offering.availablePackages;
    if (packages.isEmpty) return _getFallbackPackages();

    // Sort packages by price ascending (cheapest = Purpose, most expensive = Elite)
    final sortedPackages = List<Package>.from(packages)
      ..sort((a, b) => a.storeProduct.price.compareTo(b.storeProduct.price));

    final mapped = <SubscriptionModel>[];

    for (int i = 0; i < sortedPackages.length; i++) {
      final pkg = sortedPackages[i];
      // Clamp index to avoid out-of-bounds if more packages than tiers
      final tierIndex = i < featureTiers.length ? i : featureTiers.length - 1;

      mapped.add(
        SubscriptionModel(
          title: tierIndex < tierNames.length
              ? tierNames[tierIndex]
              : pkg.storeProduct.title,
          price: pkg.storeProduct.price,
          period: tierIndex < tierPeriods.length
              ? tierPeriods[tierIndex]
              : (pkg.packageType == PackageType.annual ? 'year' : 'month'),
          features: featureTiers[tierIndex],
          revenueCatPackage: pkg,
        ),
      );
    }

    return mapped;
  }

  List<SubscriptionModel> _getFallbackPackages() {
    return [
      SubscriptionModel(
        title: 'Purpose Plan Monthly',
        price: 9.99,
        period: 'month',
        features: _purposeFeatures,
      ),
      SubscriptionModel(
        title: 'Covenant Plan Monthly',
        price: 19.99,
        period: 'month',
        features: _covenantFeatures,
      ),
      SubscriptionModel(
        title: 'Premium',
        price: 49.99,
        period: '6 months',
        features: _premiumFeatures,
      ),
      SubscriptionModel(
        title: 'Covenant Elite Yearly',
        price: 70.99,
        period: 'year',
        features: _eliteFeatures,
      ),
    ];
  }

  Widget _subscriptionCardWidget(
    SubscriptionModel package,
    int index, {
    String activeProductId = '',
  }) {
    final isSelected = _selectedIndex == index;
    final isActivePlan = package.revenueCatPackage != null &&
        package.revenueCatPackage!.identifier == activeProductId;
    final displayPrice = package.revenueCatPackage != null
        ? '${package.revenueCatPackage!.storeProduct.priceString}/${package.period}'
        : '\$${package.price.toStringAsFixed(2)}/${package.period}';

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
            color: isActivePlan
                ? Colors.green
                : isSelected
                ? AppColors.primary
                : AppColors.border,
            width: isSelected || isActivePlan ? 2 : 1,
          ),
          boxShadow: [
            BoxShadow(
              color: isSelected
                  ? AppColors.primary.withValues(alpha: 0.2)
                  : const Color(0xff242424).withValues(alpha: 0.1),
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
            if (isActivePlan)
              Container(
                padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 3.h),
                margin: EdgeInsets.only(bottom: 6.h),
                decoration: BoxDecoration(
                  color: Colors.green,
                  borderRadius: BorderRadius.circular(20.r),
                ),
                child: Text(
                  'Active Plan',
                  style: TextStyle(
                    color: AppColors.white,
                    fontSize: 10.sp,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              )
            else if (isSelected)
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
              textAlign: TextAlign.center,
              style: TextStyle(
                color: AppColors.text,
                fontSize: 14.sp,
                fontWeight: FontWeight.w500,
              ),
            ),
            SizedBox(height: 6.h),
            Text(
              displayPrice,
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
            }),
          ],
        ),
      ),
    );
  }

  void _showUpgradeBottomSheet(SubscriptionModel plan) {
    // Dynamic price string for Confirmation summary
    final confirmationPrice = plan.revenueCatPackage != null
        ? plan.revenueCatPackage!.storeProduct.priceString
        : '\$${plan.price.toStringAsFixed(2)}';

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
                        Expanded(
                          child: Text(
                            plan.title,
                            style: TextStyle(
                              fontSize: 16.sp,
                              fontWeight: FontWeight.w600,
                              color: AppColors.text,
                            ),
                          ),
                        ),
                        Text(
                          confirmationPrice,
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
                      'Billed every ${plan.period}',
                      style: TextStyle(
                        fontSize: 13.sp,
                        color: AppColors.textDeemed,
                      ),
                    ),
                    SizedBox(height: 12.h),
                    Divider(color: AppColors.border, height: 1),
                    SizedBox(height: 12.h),
                    ...plan.features.map(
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
              Consumer<SubscriptionProvider>(
                builder: (context, provider, _) {
                  return PrimaryButton(
                    text: provider.loading ? 'Processing...' : 'Confirm & Pay',
                    width: double.infinity,
                    loading: provider.loading,
                    onTap: provider.loading
                        ? null
                        : () async {
                            Navigator.pop(context);
                            await _processPayment(plan);
                          },
                  );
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

  Future<void> _processPayment(SubscriptionModel plan) async {
    final provider = context.read<SubscriptionProvider>();

    if (plan.revenueCatPackage != null) {
      final success = await provider.purchasePackage(plan.revenueCatPackage!);
      if (success && mounted) {
        Navigator.pop(context);
      }
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Processing ${plan.title} plan subscription...'),
          backgroundColor: AppColors.primary,
          behavior: SnackBarBehavior.floating,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(8.r),
          ),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        width: double.infinity,
        height: double.infinity,
        color: AppColors.surface,
        child: Consumer<SubscriptionProvider>(
          builder: (context, provider, _) {
            final packages = _buildSubscriptionPackages(
              provider.currentOffering,
            );

            return Column(
              children: [
                Expanded(
                child: ListView(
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
                        colorFilter: const ColorFilter.mode(
                          AppColors.white,
                          BlendMode.srcIn,
                        ),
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
                          style: TextStyle(
                            color: AppColors.white,
                            fontSize: 14.sp,
                          ),
                          textAlign: TextAlign.center,
                        ),
                      ),
                    ],
                  ),
                ),
                SizedBox(height: 20.h),
                SizedBox(
                  height: 345.h,
                  child: provider.loading
                      ? Center(
                          child: CircularProgressIndicator(
                            color: AppColors.primary,
                          ),
                        )
                      : SingleChildScrollView(
                          scrollDirection: Axis.horizontal,
                          padding: EdgeInsets.only(left: 20.w),
                          child: Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              ...packages.asMap().entries.map(
                                (entry) => _subscriptionCardWidget(
                                  entry.value,
                                  entry.key,
                                  activeProductId: provider.activeProductId,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
                ),
                SafeArea(
                  child: Padding(
                    padding: EdgeInsets.symmetric(horizontal: 20.w),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        PrimaryButton(
                          text: provider.isSubscribed
                              ? 'Current Plan Active'
                              : _selectedIndex != null
                                  ? 'Upgrade'
                                  : 'Select a Plan',
                          width: 1.sw - 40.w,
                          backgroundColor: provider.isSubscribed
                              ? Colors.green
                              : _selectedIndex != null
                                  ? AppColors.primary
                                  : AppColors.deselected,
                          onTap: provider.isSubscribed || _selectedIndex == null
                              ? null
                              : () => _showUpgradeBottomSheet(
                                    packages[_selectedIndex!],
                                  ),
                        ),
                        SizedBox(height: 8.h),
                        GestureDetector(
                          onTap: provider.restoreLoading
                              ? null
                              : () async {
                                  final restored = await provider
                                      .restorePurchases();
                                  if (restored && mounted) Navigator.pop(context);
                                },
                          child: Padding(
                            padding: EdgeInsets.symmetric(vertical: 8.h),
                            child: Text(
                              provider.restoreLoading
                                  ? 'Restoring...'
                                  : 'Restore Purchases',
                              style: TextStyle(
                                color: AppColors.textDeemed,
                                fontSize: 13.sp,
                                decoration: TextDecoration.underline,
                                decorationColor: AppColors.textDeemed,
                              ),
                            ),
                          ),
                        ),
                        SizedBox(height: 12.h),
                      ],
                    ),
                  ),
                ),
              ],
            );
          },
        ),
      ),
    );
  }
}
