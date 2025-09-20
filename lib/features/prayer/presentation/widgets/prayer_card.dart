import 'package:cached_network_image/cached_network_image.dart';
import 'package:christian_dating_app/features/prayer/presentation/provider/prayer_provider.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import '../../../../core/constants/app_colors.dart';
import 'package:christian_dating_app/routes.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:intl/intl.dart';
import '../../../../utils.dart' as utils;
import '../../data/model/prayer_model.dart';

class PrayerCard extends StatefulWidget {
  final PrayerModel prayerModel;




  const PrayerCard({super.key, required this.prayerModel});

  @override
  State<PrayerCard> createState() => _PrayerCardState();
}

class _PrayerCardState extends State<PrayerCard> {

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
    final prayerProvider=context.watch<PrayerProvider>();



    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: Container(
        width: double.infinity,
        padding: EdgeInsets.all(12.w),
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
          mainAxisAlignment: MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                ClipRRect(
                  borderRadius: BorderRadius.circular(28.r),
                  child: CachedNetworkImage(
                    imageUrl: widget.prayerModel.photo,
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
                        widget.prayerModel.fullName,
                        style: TextStyle(
                          color: AppColors.text,
                          fontSize: 16.sp,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      Text(
                        widget.prayerModel.location,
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
                  formatChatTimestamp( widget.prayerModel.createdAt),
                  style: TextStyle(color: AppColors.hintText, fontSize: 12.sp),
                ),
              ],
            ),
            SizedBox(height: 18.h),
            Text(
              widget.prayerModel.text,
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
                    context.push(CustomRouts.prayerList,extra: widget.prayerModel.id);
                  },
                  child: Text(
                    '${ widget.prayerModel.prayersCount} People prayed',
                    style: TextStyle(color: AppColors.hintText, fontSize: 13.sp),
                  ),
                ),
                InkWell(
                  onTap: () {

                    if(!widget.prayerModel.isPrayed){
                      context.read<PrayerProvider>().prayed(widget.prayerModel.id);
                      if(prayerProvider.prayedError.isNotEmpty){
                        utils.showCustomToast(text: prayerProvider.prayedError,toastType: utils.ToastTypesInfo(utils.ToastTypes.error));
                      }
                    }

                  },
                  borderRadius: BorderRadius.circular(6.r),
                  child: Container(
                    padding: EdgeInsets.symmetric(vertical: 8.w, horizontal: 12.w),
                    decoration: BoxDecoration(
                      // color: AppColors.primary.withValues(alpha: 0.3),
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
                          widget.prayerModel.isPrayed?'I Prayed':'Pray',
                          style: TextStyle(
                            color: AppColors.primary,
                            fontSize: 14.sp,
                            fontWeight: FontWeight.w500,
                          ),

                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
