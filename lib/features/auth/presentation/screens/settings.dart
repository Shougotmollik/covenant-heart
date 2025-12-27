import 'dart:developer';

import 'package:christian_dating_app/routes.dart';
import 'package:christian_dating_app/widgets/primary_app_bar.dart';
import 'package:christian_dating_app/widgets/primary_button.dart';
import 'package:christian_dating_app/widgets/secondary_button.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../utils.dart' as utils;
import '../widgets/switch.dart';
import '../provider/auth_provider.dart';

class SettingsScreen extends StatefulWidget {
  const SettingsScreen({super.key});

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  Widget _notificationContainer(AuthProvider authProvider) {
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
          Container(
            margin: EdgeInsets.only(top: 18.h),
            child: Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        "New Match",
                        style: TextStyle(
                          color: AppColors.text,
                          fontWeight: FontWeight.w600,
                          fontSize: 16.sp,
                        ),
                      ),
                      Text(
                        "Receive a notification when ever you get a new match",
                        style: TextStyle(
                          color: AppColors.hintText,
                          fontSize: 12.sp,
                        ),
                      ),
                    ],
                  ),
                ),
                SizedBox(width: 12.w),
                CustomSwitch(
                  value: authProvider.userModel!.notificationOnNewMatch,
                  onToggle: (newValue) {
                    return authProvider.settingsToggleUpdate(
                      "notification_on_new_match",
                      newValue,
                    );
                  },
                ),
              ],
            ),
          ),
          Container(
            margin: EdgeInsets.only(top: 18.h),
            child: Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        "Message",
                        style: TextStyle(
                          color: AppColors.text,
                          fontWeight: FontWeight.w600,
                          fontSize: 16.sp,
                        ),
                      ),
                      Text(
                        "Receive a notification when you get a new message",
                        style: TextStyle(
                          color: AppColors.hintText,
                          fontSize: 12.sp,
                        ),
                      ),
                    ],
                  ),
                ),
                SizedBox(width: 12.w),
                CustomSwitch(
                  value: authProvider.userModel!.notificationOnNewMessage,
                  onToggle: (newValue) {
                    return authProvider.settingsToggleUpdate(
                      "notification_on_new_message",
                      newValue,
                    );
                  },
                ),
              ],
            ),
          ),
          Container(
            margin: EdgeInsets.only(top: 18.h),
            child: Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        "Prayer Updates",
                        style: TextStyle(
                          color: AppColors.text,
                          fontWeight: FontWeight.w600,
                          fontSize: 16.sp,
                        ),
                      ),
                      Text(
                        "Receive a notification when someone prays for you.",
                        style: TextStyle(
                          color: AppColors.hintText,
                          fontSize: 12.sp,
                        ),
                      ),
                    ],
                  ),
                ),
                SizedBox(width: 12.w),
                CustomSwitch(
                  value: authProvider.userModel!.notificationOnNewPrayer,
                  onToggle: (newValue) {
                    return authProvider.settingsToggleUpdate(
                      "notification_on_new_prayer",
                      newValue,
                    );
                  },
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // Widget _toggleItem({required String title, required String details}) {
  //   return Container(
  //     margin: EdgeInsets.only(top: 18.h),
  //     child: Row(
  //       children: [
  //         Expanded(
  //           child: Column(
  //             crossAxisAlignment: CrossAxisAlignment.start,
  //             children: [
  //               Text(
  //                 title,
  //                 style: TextStyle(
  //                   color: AppColors.text,
  //                   fontWeight: FontWeight.w600,
  //                   fontSize: 16.sp,
  //                 ),
  //               ),
  //               Text(
  //                 details,
  //                 style: TextStyle(color: AppColors.hintText, fontSize: 12.sp),
  //               ),
  //             ],
  //           ),
  //         ),
  //         SizedBox(width: 12.w),
  //         // CustomSwitch(),
  //       ],
  //     ),
  //   );
  // }

  Widget _privacyContainer(AuthProvider authProvider) {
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

          Container(
            margin: EdgeInsets.only(top: 18.h),
            child: Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        "Show Age",
                        style: TextStyle(
                          color: AppColors.text,
                          fontWeight: FontWeight.w600,
                          fontSize: 16.sp,
                        ),
                      ),
                      Text(
                        "Display your age on profile",
                        style: TextStyle(
                          color: AppColors.hintText,
                          fontSize: 12.sp,
                        ),
                      ),
                    ],
                  ),
                ),
                SizedBox(width: 12.w),
                CustomSwitch(
                  value: authProvider.userModel!.showAge,
                  onToggle: (newValue) {
                    return authProvider.settingsToggleUpdate(
                      "show_age",
                      newValue,
                    );
                  },
                ),
              ],
            ),
          ),

          Container(
            margin: EdgeInsets.only(top: 18.h),
            child: Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        "Show Location",
                        style: TextStyle(
                          color: AppColors.text,
                          fontWeight: FontWeight.w600,
                          fontSize: 16.sp,
                        ),
                      ),
                      Text(
                        "Display your city and country on your profile.",
                        style: TextStyle(
                          color: AppColors.hintText,
                          fontSize: 12.sp,
                        ),
                      ),
                    ],
                  ),
                ),
                SizedBox(width: 12.w),
                CustomSwitch(
                  value: authProvider.userModel!.showLocation,
                  onToggle: (newValue) {
                    return authProvider.settingsToggleUpdate(
                      "show_location",
                      newValue,
                    );
                  },
                ),
              ],
            ),
          ),

          Container(
            margin: EdgeInsets.only(top: 18.h),
            child: Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        "Online Status",
                        style: TextStyle(
                          color: AppColors.text,
                          fontWeight: FontWeight.w600,
                          fontSize: 16.sp,
                        ),
                      ),
                      Text(
                        "Show when you\'re Online.",
                        style: TextStyle(
                          color: AppColors.hintText,
                          fontSize: 12.sp,
                        ),
                      ),
                    ],
                  ),
                ),
                SizedBox(width: 12.w),
                CustomSwitch(
                  value: authProvider.userModel!.showOnlineStatus,
                  onToggle: (newValue) {
                    return authProvider.settingsToggleUpdate(
                      "show_online_status",
                      newValue,
                    );
                  },
                ),
              ],
            ),
          ),

          // _toggleItem(
          //   title: 'Online Status',
          //   details: 'Show when you\'re Online.',
          // ),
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
            name: 'Report',
            onTap: () {
              myRoutes.push(CustomRouts.report);
            },
          ),

        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final authProvider = context.watch<AuthProvider>();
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
              _moreOptionsContainer(),
              SizedBox(height: 72.h),
            ],
          ),
        ),
      ),
    );
  }
}