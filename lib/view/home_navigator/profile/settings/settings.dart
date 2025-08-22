import 'package:christian_dating_app/constants/app_colors.dart';
import 'package:christian_dating_app/routes.dart';
import 'package:christian_dating_app/view/home_navigator/profile/widgets/switch.dart';
import 'package:christian_dating_app/widgets/primary_app_bar.dart';
import 'package:christian_dating_app/widgets/primary_button.dart';
import 'package:christian_dating_app/widgets/secondary_button.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:shared_preferences/shared_preferences.dart';

class SettingsScreen extends StatefulWidget {
  const SettingsScreen({super.key});

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  Widget _notificationContainer() {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(18.w),
      margin: EdgeInsets.only(left: 20.w, right: 20.w, bottom: 24.h, top: 24.h),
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
        children: [
          Row(
            children: [
              SvgPicture.asset(
                'assets/icons/notification.svg',
                width: 24.w,
                height: 24.w,
              ),
              SizedBox(width: 8.w),
              Text(
                'Notification',
                style: TextStyle(
                  color: AppColors.text,
                  fontSize: 18.sp,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
          SizedBox(height: 12.w),
          _toggleItem(
            title: 'New Match',
            details: 'Receive a notification when ever you get a new match',
          ),
          _toggleItem(
            title: 'Message',
            details: 'Receive a notification when you get a new message',
          ),
          _toggleItem(
            title: 'Prayer Updates',
            details: 'Receive a notification when someone prays for you.',
          ),
        ],
      ),
    );
  }

  Widget _toggleItem({required String title, required String details}) {
    return Container(
      margin: EdgeInsets.only(top: 18.h),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: TextStyle(
                    color: AppColors.text,
                    fontWeight: FontWeight.w600,
                    fontSize: 16.sp,
                  ),
                ),
                Text(
                  details,
                  style: TextStyle(color: AppColors.hintText, fontSize: 12.sp),
                ),
              ],
            ),
          ),
          SizedBox(width: 12.w),
          CustomSwitch(),
        ],
      ),
    );
  }

  Widget _privacyContainer() {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(18.w),
      margin: EdgeInsets.only(left: 20.w, right: 20.w, bottom: 24.h),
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
        children: [
          Row(
            children: [
              SvgPicture.asset(
                'assets/icons/security.svg',
                width: 24.w,
                height: 24.w,
              ),
              SizedBox(width: 8.w),
              Text(
                'Privacy',
                style: TextStyle(
                  color: AppColors.text,
                  fontSize: 18.sp,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
          SizedBox(height: 12.w),
          _toggleItem(
            title: 'Show Age',
            details: 'Display your age on profile.',
          ),
          _toggleItem(
            title: 'Show Location',
            details: 'Display your city and country on your profile.',
          ),
          _toggleItem(
            title: 'Online Status',
            details: 'Show when you\'re Online.',
          ),
        ],
      ),
    );
  }

  Widget _accountOptions({
    required String name,
    Widget? leading,
    VoidCallback? onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: double.infinity,
        margin: EdgeInsets.only(bottom: 18.h),
        padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 12.w),
        decoration: BoxDecoration(
          color: Colors.transparent,
          border: Border.all(color: AppColors.border),
          borderRadius: BorderRadius.circular(6.r),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            if (leading != null)
              Padding(
                padding: EdgeInsets.only(right: 12.w),
                child: leading,
              ),
            Text(
              name,
              style: TextStyle(color: AppColors.text, fontSize: 14.sp),
              textAlign: TextAlign.start,
            ),
          ],
        ),
      ),
    );
  }

  Widget _moreOptionsContainer() {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(18.w),
      margin: EdgeInsets.only(left: 20.w, right: 20.w, bottom: 24.h),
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
            'Account',
            style: TextStyle(
              color: AppColors.text,
              fontSize: 18.sp,
              fontWeight: FontWeight.w600,
            ),
          ),
          SizedBox(height: 18.h),
          _accountOptions(
            name: 'Community Guideline',
            onTap: () {
              myRoutes.push(CustomRouts.communityGuideline);
            },
          ),
          _accountOptions(
            name: 'Privacy Policy',
            onTap: () {
              myRoutes.push(CustomRouts.privacyPolicy);
            },
          ),
          _accountOptions(
            name: 'Terms & Condition',
            onTap: () {
              myRoutes.push(CustomRouts.termsServices);
            },
          ),
          _accountOptions(
            name: 'Changes Password',
            onTap: () {
              myRoutes.push(CustomRouts.changePassword);
            },
          ),
          _accountOptions(
            name: 'Blocked Accounts',
            onTap: () {
              myRoutes.push(CustomRouts.blockedList);
            },
          ),
          _accountOptions(
            name: 'Log Out',
            leading: SvgPicture.asset(
              'assets/icons/logout.svg',
              width: 24.w,
              height: 24.w,
            ),
            onTap: () {
              showLogoutModal(context: context);
            },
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
        child: SingleChildScrollView(
          child: Column(
            children: [
              PrimaryAppBar(
                title: 'Settings',
                padding: EdgeInsets.only(
                  left: 20.w,
                  right: 20.w,
                  top: 12.h,
                  bottom: 18.h,
                ),
              ),
              _notificationContainer(),
              _privacyContainer(),
              _moreOptionsContainer(),
              SizedBox(height: 72.h),
            ],
          ),
        ),
      ),
    );
  }
}

showLogoutModal({required BuildContext context, isDelete = false}) {
  showModalBottomSheet(
    context: context,
    backgroundColor: Colors.transparent,
    builder: (BuildContext context) {
      return Container(
        padding: EdgeInsets.only(
          left: 20.w,
          right: 20.w,
          top: 4.h,
          bottom: 20.h,
        ),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.only(
            topLeft: Radius.circular(20),
            topRight: Radius.circular(20),
          ),
          color: AppColors.containerBg,
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            // Logout Title
            Container(
              height: 3.h,
              width: 36.w,
              decoration: BoxDecoration(
                color: AppColors.containerBg,
                borderRadius: BorderRadius.circular(4),
              ),
            ),
            SizedBox(height: 16.h),
            Text(
              'Logout',
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.w600,
                color: Colors.red,
              ),
            ),
            SizedBox(height: 16.h),
            Container(
              height: 0.5.w,
              width: double.infinity,
              color: AppColors.hintText,
            ),
            SizedBox(height: 16.h),
            // Confirmation Message
            Text(
              'Are you sure you want to logout?',
              style: TextStyle(
                fontSize: 16.sp,
                color: AppColors.hintText,
                fontWeight: FontWeight.w500,
              ),
            ),
            SizedBox(height: 24.h),
            // Buttons Row
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                SecondaryButton(
                  text: 'Cancel',
                  width: (1.sw - 40.w - 18.w) / 2,
                  color: AppColors.primary,
                  onTap: () {
                    Navigator.of(context).pop();
                  },
                  borderRadius: BorderRadius.circular(36.r),
                ),
                SizedBox(width: 18.w),
                PrimaryButton(
                  text: 'Confirm',
                  width: (1.sw - 40.w - 18.w) / 2,
                  borderRadius: BorderRadius.circular(36.r),
                  onTap: () async {
                    final localStorage = await SharedPreferences.getInstance();
                    await localStorage.clear();

                    myRoutes.go(CustomRouts.splash);
                  },
                ),
              ],
            ),
            SizedBox(height: 16),
          ],
        ),
      );
    },
  );
}
