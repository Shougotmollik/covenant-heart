import 'dart:typed_data';

import 'package:cached_network_image/cached_network_image.dart';
import 'package:christian_dating_app/features/auth/data/model/user_model.dart';
import 'package:christian_dating_app/features/auth/presentation/provider/auth_provider.dart';
import 'package:provider/provider.dart';
import '../../../../core/constants/app_colors.dart';
import 'package:christian_dating_app/routes.dart';
import 'package:christian_dating_app/features/auth/presentation/widgets/switch.dart';
import 'package:christian_dating_app/widgets/primary_button.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:christian_dating_app/utils.dart' as utils;

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  Uint8List? _image;

  void _onImagePicked() {
    utils.showImagePickerOptions(context, (source) async {
      final image = await utils.pickSingleImage(
        context: context,
        source: source,
      );

      if (image != null) {
        setState(() {
          _image = image;
        });

        _handleNext();
      }
    });
  }

  void _handleNext() async {
    if (_image == null) {
      utils.showCustomToast(
        text: "Please Select Photo",
        toastType: utils.ToastTypesInfo(utils.ToastTypes.error),
      );
      return;
    }
    final authProvider = context.read<AuthProvider>();
    await authProvider.uploadImage(_image!).then((value) {
      if (authProvider.uploadImageErrorMessage.isNotEmpty) {
        if (mounted) {
          utils.showCustomToast(
            text: authProvider.uploadImageErrorMessage,
            toastType: utils.ToastTypesInfo(utils.ToastTypes.error),
          );
        }
      } else if (authProvider.uploadImageSuccess.isNotEmpty) {
        if (mounted) {
          utils.showCustomToast(
            text: "Photo uploaded Successfully",
            toastType: utils.ToastTypesInfo(utils.ToastTypes.success),
          );
        }
      }
    });
  }

  Widget _mainProfileContainer(UserModel userModel) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 18.w),
      margin: EdgeInsets.symmetric(horizontal: 20.w),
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
          Stack(
            alignment: Alignment.bottomRight,
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(62.r),
                child: userModel.photo == null
                    ? Container(
                        height: 124.w,
                        width: 124.w,
                        decoration: BoxDecoration(
                          color: Colors.grey[400],
                          borderRadius: BorderRadius.circular(62.r),
                        ),
                        child: Center(
                          child: SvgPicture.asset(
                            'assets/icons/user.svg',
                            width: 64.w,
                            color: Colors.white,
                          ),
                        ),
                      )
                    : CachedNetworkImage(
                        imageUrl: userModel.photo!,
                        height: 124.w,
                        width: 124.w,
                        fit: BoxFit.cover,
                        placeholder: (context, url) {
                          return Container(
                            height: 124.w,
                            width: 124.w,
                            decoration: BoxDecoration(
                              color: Colors.grey,
                              borderRadius: BorderRadius.circular(62.r),
                            ),
                          );
                        },
                      ),
              ),
              GestureDetector(
                onTap: _onImagePicked,
                child: CircleAvatar(
                  radius: 18.r,
                  backgroundColor: AppColors.primary,
                  child: Icon(Icons.edit, color: Colors.white, size: 18.sp),
                ),
              ),
            ],
          ),
          SizedBox(height: 6.h),
          Text(
            "${userModel.fullName}, ${userModel.profile.age}",
            style: TextStyle(
              color: AppColors.text,
              fontSize: 18.sp,
              fontWeight: FontWeight.w600,
            ),
          ),
          SizedBox(height: 6.h),
          Container(
            width: userModel.isVerified == true ? 85.w : 100.w,
            padding: EdgeInsets.symmetric(vertical: 4.h, horizontal: 8.w),
            decoration: BoxDecoration(
              border: Border.all(
                color: userModel.isVerified == true ? Colors.green : Colors.red,
              ),
              borderRadius: BorderRadius.circular(8.r),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Image.asset(
                  userModel.isVerified == true
                      ? 'assets/icons/verified.png'
                      : 'assets/icons/unverified.png',
                  width: 14.w,
                  height: 14.w,
                ),
                SizedBox(width: 4.w),
                Text(
                  userModel.isVerified == true ? 'Verified' : "Unverified",
                  style: TextStyle(
                    color: userModel.isVerified == true
                        ? Colors.green
                        : Colors.red,
                    fontSize: 12.sp,
                    fontWeight: FontWeight.w400,
                  ),
                ),
              ],
            ),
          ),
          SizedBox(height: 6.h),

          Text(
            userModel.profile.location,
            style: TextStyle(
              color: AppColors.textDeemed,
              fontSize: 12.sp,
              fontWeight: FontWeight.w400,
            ),
            textAlign: TextAlign.center,
          ),
          SizedBox(height: 6.h),
          Text(
            userModel.profile.faithAndChurch,
            style: TextStyle(
              color: AppColors.primary,
              fontSize: 16.sp,
              fontWeight: FontWeight.w500,
            ),
          ),
          SizedBox(height: 6.h),
          Wrap(
            runSpacing: 12.w,
            spacing: 12.w,
            children: userModel.profile.hobbies.map((item) {
              return Container(
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(8.r),
                  color: AppColors.border.withValues(alpha: 0.3),
                ),
                padding: EdgeInsets.symmetric(vertical: 8.w, horizontal: 8.w),
                child: Text(
                  item,
                  style: TextStyle(
                    color: AppColors.text,
                    fontSize: 14.sp,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              );
            }).toList(),
          ),
        ],
      ),
    );
  }

  Widget _dateReadyMode(AuthProvider authProvider) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(12.w),
      margin: EdgeInsets.symmetric(horizontal: 20.w),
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
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Date Ready Mode',
                  style: TextStyle(
                    color: AppColors.text,
                    fontSize: 18.sp,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                SizedBox(height: 6.w),
                Text(
                  'Let others know you are open to dating.',
                  style: TextStyle(color: AppColors.hintText, fontSize: 13.sp),
                ),
              ],
            ),
          ),
          SizedBox(width: 12.w),
          CustomSwitch(
            value: authProvider.userModel!.dateReadyMode,
            onToggle: (newValue) {
              return authProvider.settingsToggleUpdate(
                'date_ready_mode',
                newValue,
              );
            },
          ),
        ],
      ),
    );
  }

  Widget _subscriptionWidget() {
    return GestureDetector(
      onTap: () {
        myRoutes.push(CustomRouts.subscription);
      },
      child: Container(
        width: double.infinity,
        padding: EdgeInsets.all(12.w),
        margin: EdgeInsets.symmetric(horizontal: 20.w),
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
                  'assets/icons/crown.svg',
                  width: 24.w,
                  height: 24.w,
                ),
                SizedBox(width: 8.w),
                Text(
                  'Subscription',
                  style: TextStyle(
                    color: AppColors.text,
                    fontSize: 18.sp,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
            SizedBox(height: 24.h),
            Container(
              width: double.infinity,
              padding: EdgeInsets.all(18.w),
              decoration: BoxDecoration(
                color: Color(0xffCE8B38).withValues(alpha: 0.1),
                borderRadius: BorderRadius.circular(10.r),
              ),
              child: Column(
                children: [
                  Text(
                    'Free Plan',
                    style: TextStyle(
                      color: AppColors.text,
                      fontSize: 18.sp,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  SizedBox(height: 12.h),
                  Text(
                    '7 days free trial',
                    style: TextStyle(
                      color: AppColors.hintText,
                      fontSize: 14.sp,
                    ),
                  ),
                ],
              ),
            ),
            SizedBox(height: 12.h),
            PrimaryButton(
              text: 'Update package',
              onTap: () {
                myRoutes.push(CustomRouts.subscription);
              },
            ),
          ],
        ),
      ),
    );
  }

  Widget _othersWidget({
    required String image,
    required String name,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: (1.sw - 40.w - 24.w) / 2,
        padding: EdgeInsets.all(12.w),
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
            SvgPicture.asset(image, width: 24.w, height: 24.w),
            SizedBox(height: 6.h),
            Text(
              name,
              style: TextStyle(
                color: AppColors.text,
                fontSize: 14.sp,
                fontWeight: FontWeight.w600,
              ),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final authProvider = context.watch<AuthProvider>();
    return Container(
      width: double.infinity,
      height: double.infinity,
      color: AppColors.surface,
      child: SingleChildScrollView(
        child: Column(
          children: [
            //SafeArea(bottom: false, child: SizedBox(height: 36.h)),
            _mainProfileContainer(authProvider.userModel!),
            SizedBox(height: 24.h),
            _dateReadyMode(authProvider),
            SizedBox(height: 24.h),
            _subscriptionWidget(),
            SizedBox(height: 24.h),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                _othersWidget(
                  image: 'assets/icons/edit.svg',
                  name: 'Edit Profile',
                  onTap: () {
                    myRoutes.push(CustomRouts.editProfile);
                  },
                ),
                SizedBox(width: 24.w),
                _othersWidget(
                  image: 'assets/icons/settings.svg',
                  name: 'Settings',
                  onTap: () {
                    myRoutes.push(CustomRouts.settings);
                  },
                ),
              ],
            ),
            SizedBox(height: 72.h),
          ],
        ),
      ),
    );
  }
}
