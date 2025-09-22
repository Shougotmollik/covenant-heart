import 'package:christian_dating_app/features/prayer/data/model/prayer_model.dart';
import 'package:christian_dating_app/features/prayer/presentation/provider/prayer_provider.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';

import '../../../../core/constants/app_colors.dart';
import 'package:christian_dating_app/widgets/primary_app_bar.dart';
import 'package:christian_dating_app/widgets/primary_button.dart';
import 'package:christian_dating_app/widgets/secondary_button.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../utils.dart' as utils;

class CreatePrayer extends StatefulWidget {
  const CreatePrayer({super.key});

  @override
  State<CreatePrayer> createState() => _CreatePrayerState();
}

class _CreatePrayerState extends State<CreatePrayer> {
  final TextEditingController postController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    final prayerProvider = context.watch<PrayerProvider>();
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
              controller: postController,
              keyboardType: TextInputType.multiline,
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
                  child: SecondaryButton(
                    text: 'Cancel',
                    height: 40.h,
                    onTap: () {
                      context.pop();
                    },
                  ),
                ),
                SizedBox(width: 18.r),
                Expanded(
                  child: PrimaryButton(
                    text: 'Post',
                    height: 40.h,
                    loading: prayerProvider.addPrayerLoading,
                    onTap: () {
                      if (postController.text.isNotEmpty) {
                        context.read<PrayerProvider>().clearAddPrayerState();
                        context
                            .read<PrayerProvider>()
                            .addPrayer(postController.text)
                            .then((value) {
                              if (prayerProvider.isAdded) {
                                utils.showCustomToast(
                                  text: "Prayer posted successfully",
                                  toastType: utils.ToastTypesInfo(
                                    utils.ToastTypes.success,
                                  ),
                                );
                                context.pop();
                              } else {
                                utils.showCustomToast(
                                  text: prayerProvider.addPrayerError,
                                  toastType: utils.ToastTypesInfo(
                                    utils.ToastTypes.error,
                                  ),
                                );
                              }
                            });
                      } else {
                        utils.showCustomToast(
                          text: "Post cant be empty",
                          toastType: utils.ToastTypesInfo(
                            utils.ToastTypes.error,
                          ),
                        );
                      }
                    },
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
