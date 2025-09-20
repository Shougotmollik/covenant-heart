import 'package:cached_network_image/cached_network_image.dart';
import 'package:provider/provider.dart';
import '../../../../core/constants/app_colors.dart';
import 'package:christian_dating_app/widgets/primary_app_bar.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';

import '../provider/prayer_provider.dart';
import 'package:intl/intl.dart';

class PrayerList extends StatefulWidget {
  final int id;

  const PrayerList({super.key, required this.id});

  @override
  State<PrayerList> createState() => _PrayerListState();
}

class _PrayerListState extends State<PrayerList> {
  @override
  void initState() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final prayerProvider = context.read<PrayerProvider>();
      prayerProvider.clearPrayerList();
      prayerProvider.getPrayerList(widget.id);
    });
    super.initState();
  }

  String formatChatTimestamp(DateTime dateTime) {
    final now = DateTime.now();
    final difference = now.difference(dateTime);

    if (difference.inDays == 0 && dateTime.day == now.day) {
      return DateFormat('h:mm a').format(dateTime);
    } else if (difference.inDays == 1) {
      return "Yesterday, ${DateFormat('h:mm a').format(dateTime)}";
    } else if (difference.inDays < 7) {
      return DateFormat('EEE, h:mm a').format(dateTime);
    } else {
      return DateFormat('MMM d, h:mm a').format(dateTime);
    }
  }

  @override
  Widget build(BuildContext context) {
    final prayerProvider = context.watch<PrayerProvider>();
    return Scaffold(
      body: Container(
        width: double.infinity,
        height: double.infinity,
        color: AppColors.surface,
        child: Column(
          children: [
            PrimaryAppBar(
              title: 'Prayer List',
              padding: EdgeInsets.only(
                left: 20.w,
                right: 20.w,
                top: 12.w,
                bottom: 18.w,
              ),
            ),
            Expanded(
              child: prayerProvider.prayerListLoading
                  ? Center(child: CircularProgressIndicator())
                  : prayerProvider.prayerListError.isNotEmpty
                  ? Center(child: Text(prayerProvider.prayerListError))
                  : prayerProvider.PrayerList.isEmpty
                  ? Center(child: Text("No data available"))
                  : ListView.builder(
                      itemCount: prayerProvider.PrayerList.length,
                      itemBuilder: (context, index) {
                        final singlePrayer = prayerProvider.PrayerList[index];
                        return Container(
                          width: double.infinity,
                          padding: EdgeInsets.all(12.w),
                          margin: EdgeInsets.only(
                            left: 20.w,
                            right: 20.w,
                            bottom: 20.w,
                          ),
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
                          child: Row(
                            children: [
                              ClipRRect(
                                borderRadius: BorderRadius.circular(28.r),
                                child: CachedNetworkImage(
                                  imageUrl: singlePrayer.sentBy.photo,
                                  width: 56.w,
                                  height: 56.w,
                                  fit: BoxFit.cover,
                                ),
                              ),
                              SizedBox(width: 12.w),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      singlePrayer.sentBy.fullName,
                                      style: TextStyle(
                                        color: AppColors.text,
                                        fontSize: 14.sp,
                                        fontWeight: FontWeight.w600,
                                      ),
                                    ),
                                    SizedBox(height: 2.h),
                                    Text(
                                      formatChatTimestamp(
                                        singlePrayer.createdAt,
                                      ),
                                      style: TextStyle(
                                        color: AppColors.hintText,
                                        fontSize: 12.sp,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              SvgPicture.asset(
                                'assets/icons/prayer.svg',
                                width: 20.w,
                                height: 20.w,
                                color: AppColors.primary,
                              ),
                            ],
                          ),
                        );
                      },
                    ),
            ),
          ],
        ),
      ),
    );
  }
}
