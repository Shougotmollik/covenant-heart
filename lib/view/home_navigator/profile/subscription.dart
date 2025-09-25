import '../../../core/constants/app_colors.dart';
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

  // Widget _subscriptionWidget({
  //   required String name,
  //   required String type,
  //   required double price,
  //   required List<String> details,
  //   required double height,
  // }) {
  //   return GestureDetector(
  //     onTap: () {
  //       setState(() {
  //         _selectedPackage = name;
  //       });
  //     },
  //     child: Container(
  //       width: 224.w,
  //       height: height,
  //       decoration: BoxDecoration(
  //         color: AppColors.containerBg,
  //         borderRadius: BorderRadius.circular(12.r),
  //         border: _selectedPackage == name
  //             ? Border.all(color: AppColors.primary)
  //             : null,
  //         boxShadow: [
  //           BoxShadow(
  //             color: Color(0xff242424).withValues(alpha: 0.1),
  //             blurRadius: 20.w,
  //           ),
  //         ],
  //       ),
  //       margin: EdgeInsets.only(right: 18.w, top: 24.h, bottom: 24.h),
  //       padding: EdgeInsets.symmetric(horizontal: 18.w, vertical: 24.w),
  //       child: Column(
  //         crossAxisAlignment: CrossAxisAlignment.center,
  //         mainAxisAlignment: MainAxisAlignment.start,
  //         children: [
  //           Text(
  //             name,
  //             style: TextStyle(
  //               color: AppColors.text,
  //               fontSize: 14.sp,
  //               fontWeight: FontWeight.w500,
  //             ),
  //           ),
  //           SizedBox(height: 6.h),
  //           Text(
  //             '\$$price/$type',
  //             style: TextStyle(
  //               color: AppColors.text,
  //               fontSize: 18.sp,
  //               fontWeight: FontWeight.w600,
  //             ),
  //           ),
  //           SizedBox(height: 18.h),
  //           Text(
  //             details,
  //             style: TextStyle(
  //               color: AppColors.text,
  //               fontSize: 13.sp,
  //               height: 1.5,
  //             ),
  //             textAlign: TextAlign.center,
  //           ),
  //         ],
  //       ),
  //     ),
  //   );
  // }


  final starterDetails = [
    {
      "status":true,
      "text": "Unlimited Likes",
    },
    {
      "status":false,
      "text": "See who Liked You",
    },
    {
      "status":false,
      "text": "Read Receipts",
    },
    {
      "status":false,
      "text": "Advance Filters",
    },
    {
      "status":false,
      "text": "Premium features",
    },
  ];
  final standardDetails = [
    {
      "status":true,
      "text": "Unlimited Likes",
    },
    {
      "status":true,
      "text": "See who Liked You",
    },
    {
      "status":true,
      "text": "Read Receipts",
    },
    {
      "status":true,
      "text": "Advance Filters",
    },
    {
      "status":false,
      "text": "Premium features",
    },
  ];
  final premiumDetails = [
    {
      "status":true,
      "text": "Unlimited Likes",
    },
    {
      "status":true,
      "text": "See who Liked You",
    },
    {
      "status":true,
      "text": "Read Receipts",
    },
    {
      "status":true,
      "text": "Advance Filters",
    },
    {
      "status":true,
      "text": "Premium features",
    },
  ];
  final covenantDetails = [
    {
      "status":true,
      "text": "Everything in premium",
    },
    {
      "status":true,
      "text": "Priority support",
    },
    {
      "status":true,
      "text": "Early access to new features",
    },
    {
      "status":true,
      "text": "Boosted visibility",
    },

  ];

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
                Container(
                      width: 224.w,
                      height: 200.h,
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
                            "Starter",
                            style: TextStyle(
                              color: AppColors.text,
                              fontSize: 14.sp,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                          SizedBox(height: 6.h),
                          Text(
                            '\$9.99/month',
                            style: TextStyle(
                              color: AppColors.text,
                              fontSize: 18.sp,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          SizedBox(height: 18.h),
                          Expanded(
                            child: ListView(
                              children: [
                                ...starterDetails.map((e) => Row(
                                  children: [
                                    Icon(
                                      e["status"] == true ? Icons.check_circle : Icons.cancel,
                                      color: e["status"] == true ? Colors.green : Colors.red,
                                      size: 16.w,
                                    ),
                                    SizedBox(width: 8.w),
                                    Expanded(
                                      child: Text(
                                        e["text"].toString(),
                                        style: TextStyle(
                                          color: AppColors.text,
                                          fontSize: 13.sp,
                                        ),
                                      ),
                                    ),
                                  ],
                                )).toList(),

                              ],
                            ),
                          )
                        ],
                      ),
                    ),
                Container(
                      width: 224.w,
                      height: 200.h,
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
                            "Standard",
                            style: TextStyle(
                              color: AppColors.text,
                              fontSize: 14.sp,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                          SizedBox(height: 6.h),
                          Text(
                            '\$19.99/month',
                            style: TextStyle(
                              color: AppColors.text,
                              fontSize: 18.sp,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          SizedBox(height: 18.h),
                          Expanded(
                            child: ListView(
                              children: [
                                ...standardDetails.map((e) => Row(
                                  children: [
                                    Icon(
                                      e["status"] == true ? Icons.check_circle : Icons.cancel,
                                      color: e["status"] == true ? Colors.green : Colors.red,
                                      size: 16.w,
                                    ),
                                    SizedBox(width: 8.w),
                                    Expanded(
                                      child: Text(
                                        e["text"].toString(),
                                        style: TextStyle(
                                          color: AppColors.text,
                                          fontSize: 13.sp,
                                        ),
                                      ),
                                    ),
                                  ],
                                )).toList(),

                              ],
                            ),
                          )
                        ],
                      ),
                    ),
                Container(
                      width: 224.w,
                      height: 200.h,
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
                            "Premium",
                            style: TextStyle(
                              color: AppColors.text,
                              fontSize: 14.sp,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                          SizedBox(height: 6.h),
                          Text(
                            '\$49.99/6 month',
                            style: TextStyle(
                              color: AppColors.text,
                              fontSize: 18.sp,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          SizedBox(height: 18.h),
                          Expanded(
                            child: ListView(
                              children: [
                                ...premiumDetails.map((e) => Row(
                                  children: [
                                    Icon(
                                      e["status"] == true ? Icons.check_circle : Icons.cancel,
                                      color: e["status"] == true ? Colors.green : Colors.red,
                                      size: 16.w,
                                    ),
                                    SizedBox(width: 8.w),
                                    Expanded(
                                      child: Text(
                                        e["text"].toString(),
                                        style: TextStyle(
                                          color: AppColors.text,
                                          fontSize: 13.sp,
                                        ),
                                      ),
                                    ),
                                  ],
                                )).toList(),

                              ],
                            ),
                          )
                        ],
                      ),
                    ),
                Container(
                      width: 224.w,
                      height: 200.h,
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
                            "Covenant plus",
                            style: TextStyle(
                              color: AppColors.text,
                              fontSize: 14.sp,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                          SizedBox(height: 6.h),
                          Text(
                            '\$90.99/year',
                            style: TextStyle(
                              color: AppColors.text,
                              fontSize: 18.sp,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          SizedBox(height: 18.h),
                          Expanded(
                            child: ListView(
                              children: [
                                ...covenantDetails.map((e) => Row(
                                  children: [
                                    Icon(
                                      e["status"] == true ? Icons.check_circle : Icons.cancel,
                                      color: e["status"] == true ? Colors.green : Colors.red,
                                      size: 16.w,
                                    ),
                                    SizedBox(width: 8.w),
                                    Expanded(
                                      child: Text(
                                        e["text"].toString(),
                                        style: TextStyle(
                                          color: AppColors.text,
                                          fontSize: 13.sp,
                                        ),
                                      ),
                                    ),
                                  ],
                                )).toList(),

                              ],
                            ),
                          )
                        ],
                      ),
                    ),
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
