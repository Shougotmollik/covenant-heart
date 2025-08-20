import 'package:cached_network_image/cached_network_image.dart';
import 'package:christian_dating_app/constants/app_colors.dart';
import 'package:christian_dating_app/routes.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';

class PrayerCard extends StatefulWidget {
  const PrayerCard({super.key});

  @override
  State<PrayerCard> createState() => _PrayerCardState();
}

class _PrayerCardState extends State<PrayerCard> {
  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(12.w),
      margin: EdgeInsets.only(bottom: 24.h, left: 20.w, right: 20.w),
      decoration: BoxDecoration(
        color: AppColors.containerBg,
        borderRadius: BorderRadius.circular(10.r),
        boxShadow: [
          BoxShadow(
            color: Color(0xff242424).withValues(alpha: 0.1),
            blurRadius: 20.w,
          ),
        ],
      ),
      child: Column(
        children: [
          Row(
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(28.r),
                child: CachedNetworkImage(
                  imageUrl: 'https://i.pravatar.cc/150?img=33',
                  width: 56.w,
                  height: 56.w,
                ),
              ),
              SizedBox(width: 12.w),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Jhon Snow',
                      style: TextStyle(
                        color: AppColors.text,
                        fontSize: 16.sp,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    Text(
                      'Brooklyn, New York',
                      style: TextStyle(
                        color: AppColors.hintText,
                        fontSize: 14.sp,
                      ),
                    ),
                  ],
                ),
              ),
              SizedBox(width: 12.w),
              Text(
                '2 hours ago',
                style: TextStyle(color: AppColors.hintText, fontSize: 12.sp),
              ),
            ],
          ),
          SizedBox(height: 18.h),
          Text(
            'Please pray for my job interview tomorrow. I really need this opportunity',
            style: TextStyle(
              height: 1.5,
              color: AppColors.text,
              fontSize: 14.sp,
            ),
          ),
          SizedBox(height: 18.h),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              GestureDetector(
                onTap: () {
                  myRoutes.push(CustomRouts.prayerList);
                },
                child: Text(
                  '12 People prayed',
                  style: TextStyle(color: AppColors.hintText, fontSize: 13.sp),
                ),
              ),
              Container(
                padding: EdgeInsets.symmetric(vertical: 8.w, horizontal: 12.w),
                decoration: BoxDecoration(
                  border: Border.all(color: AppColors.primary),
                  borderRadius: BorderRadius.circular(6.r),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    SvgPicture.asset(
                      'assets/icons/bottom_nav/prayer.svg',
                      width: 20.w,
                      color: AppColors.primary,
                    ),
                    SizedBox(width: 12.w),
                    Text(
                      'I Prayed',
                      style: TextStyle(
                        color: AppColors.primary,
                        fontSize: 14.sp,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
