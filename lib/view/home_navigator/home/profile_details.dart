import 'package:christian_dating_app/constants/app_colors.dart';
import 'package:christian_dating_app/model/person.dart';
import 'package:christian_dating_app/routes.dart';
import 'package:christian_dating_app/view/home_navigator/home/widgets/swipe_card.dart';
import 'package:christian_dating_app/view/home_navigator/message/conversation_screen.dart';
import 'package:christian_dating_app/widgets/primary_app_bar.dart';
import 'package:christian_dating_app/widgets/primary_button.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';

class ProfileDetails extends StatefulWidget {
  final Person profile;

  const ProfileDetails({super.key, required this.profile});

  @override
  State<ProfileDetails> createState() => _ProfileDetailsState();
}

class _ProfileDetailsState extends State<ProfileDetails> {
  Widget _matchContainer() {
    return Container(
      width: 1.sw - 40.w,
      height: ((1.sw - 40.w) * 16) / 9,
      padding: EdgeInsets.all(12.w),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12.r),
        color: AppColors.containerBg,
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
          Container(
            width: 1.sw - 40.w - 24.w,
            height: ((1.sw - 40.w - 24.w) * 4.2) / 3,
            child: SwipeCard(
              showUserIcon: false,
              width: 1.sw - 40.w - 24.w,
              person: widget.profile,
              onDisLicked: () {
                // _cardSwiperController.swipe(CardSwiperDirection.left);
              },
              onLiked: () {
                // _cardSwiperController.swipe(CardSwiperDirection.right);
              },
            ),
          ),
          SizedBox(height: 18.h),
          Text(
            '${widget.profile.name}, ${widget.profile.age}',
            style: TextStyle(
              color: AppColors.text,
              fontSize: 18.sp,
              fontWeight: FontWeight.w600,
            ),
          ),
          Text(
            '${widget.profile.address}',
            style: TextStyle(color: AppColors.hintText, fontSize: 14.sp),
          ),
          SizedBox(height: 18.h),
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Row(
              spacing: 12.w,
              children: widget.profile.interest.map((item) {
                return Container(
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(12.r),
                    color: AppColors.border.withValues(alpha: 0.3),
                  ),
                  padding: EdgeInsets.symmetric(
                    vertical: 8.w,
                    horizontal: 16.w,
                  ),
                  child: Text(
                    item,
                    style: TextStyle(
                      color: AppColors.text,
                      fontSize: 12.sp,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                );
              }).toList(),
            ),
          ),
        ],
      ),
    );
  }

  Widget _lifeStyleWidget({required String name, required String value}) {
    return Container(
      margin: EdgeInsets.only(bottom: 6.h),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            name,
            style: TextStyle(
              color: AppColors.hintText,
              fontSize: 14.sp,
              height: 1.6,
            ),
          ),
          Text(
            value,
            style: TextStyle(
              color: AppColors.hintText,
              fontSize: 14.sp,
              height: 1.6,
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
        child: SingleChildScrollView(
          child: Column(
            children: [
              PrimaryAppBar(title: widget.profile.name),
              _matchContainer(),
              SizedBox(height: 24.h),
              Container(
                width: 1.sw - 40.w,
                padding: EdgeInsets.all(12.w),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(12.r),
                  color: AppColors.containerBg,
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
                    Text(
                      'About Me',
                      style: TextStyle(
                        color: AppColors.text,
                        fontSize: 16.sp,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    SizedBox(height: 12.h),
                    Text(
                      'is simply dummy text of the printing and typesetting industry. Lorem Ipsum has been the industry\'s standard dummy text ever since the 1500s, when an',
                      style: TextStyle(
                        color: AppColors.hintText,
                        fontSize: 14.sp,
                        height: 1.6,
                      ),
                    ),
                  ],
                ),
              ),
              SizedBox(height: 24.h),
              Container(
                width: 1.sw - 40.w,
                padding: EdgeInsets.all(12.w),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(12.r),
                  color: AppColors.containerBg,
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
                    Text(
                      'Faith & Lifestyle',
                      style: TextStyle(
                        color: AppColors.text,
                        fontSize: 16.sp,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    SizedBox(height: 12.h),
                    _lifeStyleWidget(name: 'Smoking', value: 'Never'),
                    _lifeStyleWidget(name: 'Drinking', value: 'Never'),
                    _lifeStyleWidget(name: 'Faith Level', value: 'Strong'),
                    _lifeStyleWidget(name: 'Fashion', value: 'Casual'),
                  ],
                ),
              ),
              SizedBox(height: 24.h),
              PrimaryButton(
                text: 'Message',
                leading: SvgPicture.asset(
                  'assets/icons/bottom_nav/message.svg',
                  width: 24.w,
                  color: AppColors.white,
                ),
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => ConversationScreen(
                        name: widget.profile.name,
                        imageUrl: widget.profile.images[0],
                      ),
                    ),
                  );
                },
              ),
              SizedBox(height: 56.h),
            ],
          ),
        ),
      ),
    );
  }
}
