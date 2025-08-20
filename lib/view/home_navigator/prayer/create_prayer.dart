import 'package:christian_dating_app/constants/app_colors.dart';
import 'package:christian_dating_app/widgets/primary_app_bar.dart';
import 'package:christian_dating_app/widgets/primary_button.dart';
import 'package:christian_dating_app/widgets/secondary_button.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class CreatePrayer extends StatefulWidget {
  const CreatePrayer({super.key});

  @override
  State<CreatePrayer> createState() => _CreatePrayerState();
}

class _CreatePrayerState extends State<CreatePrayer> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        width: double.infinity,
        height: double.infinity,
        color: AppColors.surface,
        padding: EdgeInsets.symmetric(horizontal: 20.w),
        child: Column(
          children: [
            SizedBox(height: 36.h),
            PrimaryAppBar(title: 'Write your prayer'),
            SizedBox(height: 36.h),
            TextField(
              minLines: 5,
              maxLines: 10,
              decoration: InputDecoration(
                hintText: 'Write here..',
                hintStyle: TextStyle(color: AppColors.border, fontSize: 14.sp),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(8.r),
                  borderSide: BorderSide(color: AppColors.border),
                ),
              ),
            ),
            SizedBox(height: 36.h),
            Row(
              children: [
                Expanded(
                  child: SecondaryButton(text: 'Cancel', height: 40.h),
                ),
                SizedBox(width: 18.r),
                Expanded(
                  child: PrimaryButton(text: 'Post', height: 40.h),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
