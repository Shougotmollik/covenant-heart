import 'package:christian_dating_app/features/home/data/model/notification_model.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:provider/provider.dart';

import '../../../../core/constants/app_colors.dart';
import 'package:christian_dating_app/widgets/primary_app_bar.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';

import '../provider/home_provider.dart';

class NotificationScreen extends StatefulWidget {
  const NotificationScreen({super.key});

  @override
  State<NotificationScreen> createState() => _NotificationScreenState();
}

class _NotificationScreenState extends State<NotificationScreen> {
  @override
  void initState() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final homeProvider = context.read<HomeProvider>();
      homeProvider.clearNotifications();
      homeProvider.getNotifications();
    });

    super.initState();
  }

  Widget _notificationItem(NotificationModel notification) {
    return Container(
      width: double.infinity,
      margin: EdgeInsets.only(bottom: 18.w),
      padding: EdgeInsets.all(12.w),
      decoration: BoxDecoration(
        border: Border.all(color: AppColors.border),
        borderRadius: BorderRadius.circular(12.r),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: EdgeInsets.only(top: 6.h),
            child: SvgPicture.asset('assets/icons/logo.svg', width: 48.w),
          ),
          SizedBox(width: 12.w),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  notification.notificationType == "Match"
                      ? 'You have a new match!'
                      : 'You received a prayer',
                  style: TextStyle(
                    color: AppColors.text,
                    fontWeight: FontWeight.w600,
                    fontSize: 16.sp,
                  ),
                ),
                Text(
                  notification.text,
                  style: TextStyle(color: AppColors.hintText, fontSize: 14.sp),
                ),
                SizedBox(height: 8.h),
                // Text(
                //   '2 hours ago',
                //   style: TextStyle(color: AppColors.hintText, fontSize: 12.sp),
                // ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final homeProvider = context.watch<HomeProvider>();

    return Scaffold(
      body: Container(
        width: double.infinity,
        height: double.infinity,
        color: AppColors.surface,
        padding: EdgeInsets.symmetric(horizontal: 20.w),
        child: Column(
          children: [
            PrimaryAppBar(title: 'Notifications'),
            Expanded(
              child: homeProvider.notificationLoading
                  ? Center(child: CircularProgressIndicator())
                  : homeProvider.notifications.isEmpty
                  ? Center(
                      child: Text(
                        'No notifications found',
                        style: TextStyle(
                          color: AppColors.hintText,
                          fontSize: 16.sp,
                        ),
                      ),
                    )
                  : ListView.builder(
                      itemCount: homeProvider.notifications.length,
                      itemBuilder: (context, index) {
                        final notification = homeProvider.notifications[index];
                        return _notificationItem(notification);
                      },
                    ),
            ),
          ],
        ),
      ),
    );
  }
}
