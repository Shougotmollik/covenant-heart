import 'package:cached_network_image/cached_network_image.dart';
import 'package:christian_dating_app/constants/app_colors.dart';
import 'package:christian_dating_app/model/match.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';

class MatchScreen extends StatefulWidget {
  const MatchScreen({super.key});

  @override
  State<MatchScreen> createState() => _MatchScreenState();
}

class _MatchScreenState extends State<MatchScreen> {
  String _selectedOption = 'Matches';

  Widget _option({
    required String name,
    required String icon,
    required int count,
  }) {
    return GestureDetector(
      onTap: () {
        setState(() {
          _selectedOption = name;
        });
      },
      child: Container(
        width: (1.sw - 40.w - 12.w) / 2,
        height: 40.h,
        decoration: BoxDecoration(
          color: name == _selectedOption ? AppColors.primary : null,
          borderRadius: BorderRadius.circular(12.r),
          border: name == _selectedOption
              ? null
              : Border.all(color: AppColors.border),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            SvgPicture.asset(
              icon,
              width: 20.w,
              height: 20.w,
              color: _selectedOption == name ? AppColors.white : AppColors.text,
            ),
            SizedBox(width: 12.w),
            Text(
              '$name ($count)',
              style: TextStyle(
                color: name == _selectedOption
                    ? AppColors.white
                    : AppColors.text,
                fontSize: 12.sp,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _matchItem({required MatchModel model}) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(12.w),
      margin: EdgeInsets.only(left: 20.w, right: 20.w, bottom: 20.w),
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
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(28.r),
                child: CachedNetworkImage(
                  imageUrl: model.image,
                  width: 56.w,
                  height: 56.w,
                ),
              ),
              SizedBox(width: 12.w),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    '${model.name}, ${model.age}',
                    style: TextStyle(
                      color: AppColors.text,
                      fontSize: 16.sp,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  Text(
                    model.address,
                    style: TextStyle(
                      color: AppColors.hintText,
                      fontSize: 12.sp,
                    ),
                  ),
                  SizedBox(height: 6.h),
                  Text(
                    model.faithLevel,
                    style: TextStyle(
                      color: AppColors.primary,
                      fontSize: 13.sp,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ),
            ],
          ),
          SizedBox(height: 18.h),
          Text(
            'Mutual Interest:',
            style: TextStyle(color: AppColors.text, fontSize: 12.sp),
          ),
          SizedBox(height: 6.h),
          Wrap(
            runSpacing: 12.w,
            spacing: 12.w,
            children: model.mutualInterest.map((item) {
              return Container(
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(12.r),
                  color: AppColors.border.withValues(alpha: 0.3),
                ),
                padding: EdgeInsets.symmetric(vertical: 6.w, horizontal: 12.w),
                child: Text(
                  item,
                  style: TextStyle(
                    color: AppColors.text,
                    fontSize: 10.sp,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              );
            }).toList(),
          ),
          SizedBox(height: 18.h),
          Row(
            children: [
              Container(
                width: (1.sw - 40.w - 24.w - 12.w) / 2,
                padding: EdgeInsets.symmetric(vertical: 8.w),
                decoration: BoxDecoration(
                  border: Border.all(color: AppColors.border),
                  borderRadius: BorderRadius.circular(6.r),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    SvgPicture.asset(
                      'assets/icons/eye.svg',
                      width: 20.w,
                      height: 20.w,
                    ),
                    SizedBox(width: 8.w),
                    Text(
                      'View Profile',
                      style: TextStyle(color: AppColors.text, fontSize: 12.sp),
                    ),
                  ],
                ),
              ),
              SizedBox(width: 12.w),
              Container(
                width: (1.sw - 40.w - 24.w - 12.w) / 2,
                padding: EdgeInsets.symmetric(vertical: 8.w),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(6.r),
                  color: AppColors.primary,
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    SvgPicture.asset(
                      'assets/icons/bottom_nav/message.svg',
                      width: 20.w,
                      height: 20.w,
                      color: AppColors.white,
                    ),
                    SizedBox(width: 8.w),
                    Text(
                      'Message',
                      style: TextStyle(color: AppColors.white, fontSize: 12.sp),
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

  Widget _likedItem({required MatchModel model}) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(12.w),
      margin: EdgeInsets.only(left: 20.w, right: 20.w, bottom: 20.w),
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
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(28.r),
                child: CachedNetworkImage(
                  imageUrl: model.image,
                  width: 56.w,
                  height: 56.w,
                ),
              ),
              SizedBox(width: 12.w),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    '${model.name}, ${model.age}',
                    style: TextStyle(
                      color: AppColors.text,
                      fontSize: 16.sp,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  Text(
                    model.address,
                    style: TextStyle(
                      color: AppColors.hintText,
                      fontSize: 12.sp,
                    ),
                  ),
                  SizedBox(height: 6.h),
                  Text(
                    model.faithLevel,
                    style: TextStyle(
                      color: AppColors.primary,
                      fontSize: 13.sp,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ),
            ],
          ),
          SizedBox(height: 18.h),
          Text(
            'Mutual Interest:',
            style: TextStyle(color: AppColors.text, fontSize: 12.sp),
          ),
          SizedBox(height: 6.h),
          Wrap(
            runSpacing: 12.w,
            spacing: 12.w,
            children: model.mutualInterest.map((item) {
              return Container(
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(12.r),
                  color: AppColors.border.withValues(alpha: 0.3),
                ),
                padding: EdgeInsets.symmetric(vertical: 6.w, horizontal: 12.w),
                child: Text(
                  item,
                  style: TextStyle(
                    color: AppColors.text,
                    fontSize: 10.sp,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              );
            }).toList(),
          ),
          SizedBox(height: 18.h),
          Row(
            children: [
              Container(
                width: (1.sw - 40.w - 24.w - 12.w) / 2,
                padding: EdgeInsets.symmetric(vertical: 8.w),
                decoration: BoxDecoration(
                  border: Border.all(color: AppColors.border),
                  borderRadius: BorderRadius.circular(6.r),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    SvgPicture.asset(
                      'assets/icons/eye.svg',
                      width: 20.w,
                      height: 20.w,
                    ),
                    SizedBox(width: 8.w),
                    Text(
                      'View Profile',
                      style: TextStyle(color: AppColors.text, fontSize: 12.sp),
                    ),
                  ],
                ),
              ),
              SizedBox(width: 12.w),
              Container(
                width: (1.sw - 40.w - 24.w - 12.w) / 2,
                padding: EdgeInsets.symmetric(vertical: 8.w),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(6.r),
                  border: Border.all(color: AppColors.border),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    SvgPicture.asset(
                      'assets/icons/heart.svg',
                      width: 20.w,
                      height: 20.w,
                      color: AppColors.text,
                    ),
                    SizedBox(width: 8.w),
                    Text(
                      'Match',
                      style: TextStyle(color: AppColors.text, fontSize: 12.sp),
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

  List<MatchModel> _matchList = [
    MatchModel(
      image: 'https://i.pravatar.cc/150?img=33',
      name: 'Rohim Mia',
      address: 'Puran Dhaka',
      faithLevel: 'Christian',
      mutualInterest: ['Cooking', 'Cleaning'],
      age: 25,
    ),
    MatchModel(
      image: 'https://i.pravatar.cc/150?img=33',
      name: 'Rohim Mia',
      address: 'Puran Dhaka',
      faithLevel: 'Christian',
      mutualInterest: ['Cooking', 'Cleaning'],
      age: 25,
    ),
    MatchModel(
      image: 'https://i.pravatar.cc/150?img=33',
      name: 'Rohim Mia',
      address: 'Puran Dhaka',
      faithLevel: 'Christian',
      mutualInterest: ['Cooking', 'Cleaning'],
      age: 25,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      height: double.infinity,
      color: AppColors.surface,
      child: SingleChildScrollView(
        child: Column(
          children: [
            SafeArea(child: SizedBox(height: 36.h), bottom: false),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                _option(
                  name: 'Matches',
                  count: 5,
                  icon: 'assets/icons/heart.svg',
                ),
                SizedBox(width: 12.w),
                _option(name: 'Liked', count: 3, icon: 'assets/icons/eye.svg'),
              ],
            ),
            SizedBox(height: 24.h),
            ..._matchList.map((item) {
              if (_selectedOption == 'Matches') {
                return _matchItem(model: item);
              } else {
                return _likedItem(model: item);
              }
            }).toList(),
            SizedBox(height: 36.h),
          ],
        ),
      ),
    );
  }
}
