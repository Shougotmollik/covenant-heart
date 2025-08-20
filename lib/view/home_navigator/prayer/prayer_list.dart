import 'package:cached_network_image/cached_network_image.dart';
import 'package:christian_dating_app/constants/app_colors.dart';
import 'package:christian_dating_app/widgets/primary_app_bar.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class PrayerList extends StatefulWidget {
  const PrayerList({super.key});

  @override
  State<PrayerList> createState() => _PrayerListState();
}

class _PrayerListState extends State<PrayerList> {
  Widget _listCard() {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(12.w),
      margin: EdgeInsets.only(left: 20.w, right: 20.w, bottom: 24.w),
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
              imageUrl: 'https://i.pravatar.cc/150?img=33',
              width: 56.w,
              height: 56.w,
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
        child: SingleChildScrollView(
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
              _listCard(),
              _listCard(),
              _listCard(),
            ],
          ),
        ),
      ),
    );
  }
}
