import 'package:christian_dating_app/core/constants/app_colors.dart';
import 'package:christian_dating_app/features/auth/presentation/provider/auth_provider.dart';
import 'package:christian_dating_app/features/auth/presentation/widgets/switch.dart';
import 'package:christian_dating_app/widgets/primary_app_bar.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:provider/provider.dart';

class NotificationsSettingsScreen extends StatefulWidget {
  const NotificationsSettingsScreen({super.key});

  @override
  State<NotificationsSettingsScreen> createState() =>
      _NotificationsSettingsScreenState();
}

class _NotificationsSettingsScreenState
    extends State<NotificationsSettingsScreen> {
  Widget _notificationItem({
    required String title,
    required String subtitle,
    required bool value,
    required Future<bool> Function(bool) onToggle,
  }) {
    return Container(
      margin: EdgeInsets.only(top: 24.h, left: 20.w, right: 20.w),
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
                SizedBox(height: 8.h),
                Text(
                  subtitle,
                  style: TextStyle(
                    color: const Color.fromARGB(255, 113, 121, 129),
                    fontSize: 12.sp,
                  ),
                ),
              ],
            ),
          ),
          SizedBox(width: 12.w),
          CustomSwitch(value: value, onToggle: onToggle),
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
                title: 'Notifications',
                padding: EdgeInsets.only(
                  left: 20.w,
                  right: 20.w,
                  top: 12.h,
                  bottom: 18.h,
                ),
              ),
              _notificationItem(
                title: "New Message",
                subtitle:
                    "Receive a notification when ever you get a new message",
                value: authProvider.userModel!.notificationOnNewMessage,
                onToggle: (newValue) {
                  return authProvider.settingsToggleUpdate(
                    "notification_on_new_message",
                    newValue,
                  );
                },
              ),
              _notificationItem(
                title: "Message",
                subtitle:
                    "Receive a notification when ever you get a new message",
                value: authProvider.userModel!.notificationOnNewMessage,
                onToggle: (newValue) {
                  return authProvider.settingsToggleUpdate(
                    "notification_on_new_message",
                    newValue,
                  );
                },
              ),
              _notificationItem(
                title: "Prayer Updates",
                subtitle: "Receive a notification when someone prays for you.",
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
      ),
    );
  }
}
