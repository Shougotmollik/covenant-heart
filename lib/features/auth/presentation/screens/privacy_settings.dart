import 'package:christian_dating_app/core/constants/app_colors.dart';
import 'package:christian_dating_app/features/auth/presentation/provider/auth_provider.dart';
import 'package:christian_dating_app/features/auth/presentation/widgets/switch.dart';
import 'package:christian_dating_app/widgets/primary_app_bar.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:provider/provider.dart';

class PrivacySettingsScreen extends StatefulWidget {
  const PrivacySettingsScreen({super.key});

  @override
  State<PrivacySettingsScreen> createState() => _PrivacySettingsScreenState();
}

class _PrivacySettingsScreenState extends State<PrivacySettingsScreen> {
  Widget _privacyItem({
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
                title: 'Privacy Settings',
                padding: EdgeInsets.only(
                  left: 20.w,
                  right: 20.w,
                  top: 12.h,
                  bottom: 18.h,
                ),
              ),
              _privacyItem(
                title: 'Show Age',
                subtitle: 'Display your age on profile',
                value: authProvider.userModel!.showAge,
                onToggle: (newValue) {
                  return authProvider.settingsToggleUpdate(
                    "show_age",
                    newValue,
                  );
                },
              ),
              _privacyItem(
                title: 'Show Location',
                subtitle: 'Display your city and country on profile',
                value: authProvider.userModel!.showLocation,
                onToggle: (newValue) {
                  return authProvider.settingsToggleUpdate(
                    "show_location",
                    newValue,
                  );
                },
              ),

              _privacyItem(
                title: 'Online Status',
                subtitle: 'Show when you\'re Online.',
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
      ),
    );
  }
}
