import 'dart:typed_data';

import 'package:cached_network_image/cached_network_image.dart';
import 'package:christian_dating_app/features/auth/data/model/user_model.dart';
import 'package:christian_dating_app/features/auth/presentation/provider/auth_provider.dart';
import 'package:christian_dating_app/widgets/secondary_button.dart';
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
      margin: EdgeInsets.symmetric(horizontal: 20.w),
      child: Column(
        children: [
          Row(
            children: [
              Stack(
                alignment: Alignment.bottomRight,
                children: [
                  ClipRRect(
                    borderRadius: BorderRadius.circular(62.r),
                    child: Container(
                      height: 104.w,
                      width: 104.w,
                      decoration: BoxDecoration(
                        color: Colors.grey[400],
                        borderRadius: BorderRadius.circular(62.r),
                      ),
                      child: userModel.photo == null
                          ? Center(
                              child: SvgPicture.asset(
                                'assets/icons/user.svg',
                                width: 64.w,
                                color: Colors.white,
                              ),
                            )
                          : CachedNetworkImage(
                              imageUrl: userModel.photo!,
                              height: double.infinity,
                              width: double.infinity,
                              fit: BoxFit.cover,
                              placeholder: (context, url) {
                                return Container(
                                  height: double.infinity,
                                  width: double.infinity,
                                  decoration: BoxDecoration(
                                    color: Colors.grey[200],
                                    borderRadius: BorderRadius.circular(62.r),
                                  ),
                                  child: SizedBox(
                                    height: 48.w,
                                    width: 48.w,
                                    child: CircularProgressIndicator(
                                      strokeWidth: 2,
                                    ),
                                  ),
                                );
                              },
                            ),
                    ),
                  ),
                  GestureDetector(
                    onTap: _onImagePicked,
                    child: CircleAvatar(
                      radius: 14.r,
                      backgroundColor: AppColors.primary,
                      child: Icon(Icons.edit, color: Colors.white, size: 14.sp),
                    ),
                  ),
                ],
              ),
              SizedBox(width: 12.w),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    userModel.fullName,
                    style: TextStyle(
                      color: AppColors.text,
                      fontSize: 18.sp,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  Text(
                    '${userModel.profile.age}, ${userModel.profile.gender}',
                    style: TextStyle(color: AppColors.text, fontSize: 14.sp),
                  ),
                  SizedBox(height: 6.h),
                  Container(
                    width: userModel.isVerified == true ? 85.w : 100.w,
                    padding: EdgeInsets.symmetric(
                      vertical: 4.h,
                      horizontal: 8.w,
                    ),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(16.r),
                      color: userModel.isVerified == true
                          ? Colors.green
                          : Colors.red,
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
                          userModel.isVerified == true
                              ? 'Verified'
                              : "Unverified",
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 12.sp,
                            fontWeight: FontWeight.w400,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ],
          ),
          SizedBox(height: 18.h),
          Text(
            userModel.profile.location,
            style: TextStyle(
              color: const Color.fromARGB(255, 90, 86, 107),
              fontSize: 13.sp,
              fontWeight: FontWeight.w400,
              height: 1.5,
            ),
            textAlign: TextAlign.start,
          ),
          SizedBox(height: 12.h),
          Container(
            width: double.infinity,
            child: Wrap(
              runSpacing: 12.w,
              spacing: 12.w,
              children: userModel.profile.hobbies.map((item) {
                return Container(
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(16.r),
                    color: AppColors.containerBg,
                    boxShadow: [
                      BoxShadow(
                        color: Color(0xff242424).withValues(alpha: 0.1),
                        blurRadius: 20.w,
                      ),
                    ],
                  ),
                  padding: EdgeInsets.symmetric(
                    vertical: 8.w,
                    horizontal: 12.w,
                  ),
                  child: Text(
                    item,
                    style: TextStyle(
                      color: AppColors.text,
                      fontSize: 12.sp,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                );
              }).toList(),
            ),
          ),
        ],
      ),
    );
  }

  Widget _dateReadyMode(AuthProvider authProvider) {
    return Container(
      width: double.infinity,
      margin: EdgeInsets.symmetric(horizontal: 20.w),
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
          Row(
            children: [
              Expanded(
                child: Text(
                  'Let others know you are open to dating.',
                  style: TextStyle(color: AppColors.hintText, fontSize: 13.sp),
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

  Widget _settingsItemWidget({
    required String icon,
    required String name,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      behavior: HitTestBehavior.translucent,
      child: Container(
        width: double.infinity,
        margin: EdgeInsets.only(bottom: 12.h, left: 20.w, right: 20.w),
        padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 12.w),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(12.r),
          color: AppColors.containerBg,
          boxShadow: [
            BoxShadow(
              color: Color(0xff242424).withValues(alpha: 0.05),
              blurRadius: 20.w,
            ),
          ],
        ),
        child: Row(
          children: [
            SvgPicture.asset(icon, width: 24.w, height: 24.w),
            SizedBox(width: 12.w),
            Text(
              name,
              style: TextStyle(
                color: AppColors.text,
                fontSize: 14.sp,
                fontWeight: FontWeight.w600,
              ),
            ),
            Spacer(),
            Icon(
              Icons.arrow_forward_ios_rounded,
              size: 18.w,
              color: AppColors.hintText,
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
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SafeArea(bottom: false, child: SizedBox(height: 36.h)),
            _mainProfileContainer(authProvider.userModel!),
            SizedBox(height: 24.h),
            _dateReadyMode(authProvider),
            SizedBox(height: 36.h),
            _settingsItemWidget(
              icon: 'assets/icons/edit.svg',
              name: 'Edit Profile',
              onTap: () {
                myRoutes.push(CustomRouts.editProfile);
              },
            ),
            _settingsItemWidget(
              icon: 'assets/icons/wallet.svg',
              name: 'Subscription',
              onTap: () {
                myRoutes.push(CustomRouts.subscription);
              },
            ),
            _settingsItemWidget(
              icon: 'assets/icons/notification.svg',
              name: 'Notifications',
              onTap: () {
                myRoutes.push(CustomRouts.notificationSettings);
              },
            ),
            _settingsItemWidget(
              icon: 'assets/icons/security.svg',
              name: 'Privacy Settings',
              onTap: () {
                myRoutes.push(CustomRouts.privacySettings);
              },
            ),
            _settingsItemWidget(
              icon: 'assets/icons/info.svg',
              name: 'Help & Information',
              onTap: () {
                myRoutes.push(CustomRouts.helpAndInformation);
              },
            ),
            _settingsItemWidget(
              icon: 'assets/icons/lock.svg',
              name: 'Change Password',
              onTap: () {
                myRoutes.push(CustomRouts.changePassword);
              },
            ),
            _settingsItemWidget(
              icon: 'assets/icons/block.svg',
              name: 'Blocked Accounts',
              onTap: () {
                myRoutes.push(CustomRouts.blockedList);
              },
            ),
            _settingsItemWidget(
              icon: 'assets/icons/report.svg',
              name: 'Report',
              onTap: () {
                myRoutes.push(CustomRouts.report);
              },
            ),
            SizedBox(height: 24.h),
            _logoutWidget(),
            SizedBox(height: 72.h),
          ],
        ),
      ),
    );
  }

  Widget _logoutWidget() {
    return GestureDetector(
      onTap: () => showLogoutModal(context: context),
      child: Container(
        decoration: BoxDecoration(
          color: Colors.red[400],
          borderRadius: BorderRadius.circular(24.r),
        ),
        margin: EdgeInsets.only(bottom: 12.h, left: 20.w, right: 20.w),
        padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 8.w),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            SvgPicture.asset(
              'assets/icons/logout.svg',
              width: 24.w,
              height: 24.w,
              color: Colors.white,
            ),
            SizedBox(width: 12.w),
            Text(
              'Log Out',
              style: TextStyle(
                color: Colors.white,
                fontSize: 12.sp,
                fontWeight: FontWeight.w600,
              ),
            ),
          ],
        ),
      ),
    );
  }

  showLogoutModal({required BuildContext context}) {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      builder: (BuildContext context) {
        return Container(
          padding: EdgeInsets.only(
            left: 20.w,
            right: 20.w,
            top: 4.h,
            bottom: 20.h,
          ),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.only(
              topLeft: Radius.circular(20),
              topRight: Radius.circular(20),
            ),
            color: AppColors.containerBg,
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              // Logout Title
              Container(
                height: 3.h,
                width: 36.w,
                decoration: BoxDecoration(
                  color: AppColors.containerBg,
                  borderRadius: BorderRadius.circular(4),
                ),
              ),
              SizedBox(height: 16.h),
              Text(
                'Logout',
                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.w600,
                  color: Colors.red,
                ),
              ),
              SizedBox(height: 16.h),
              Container(
                height: 0.5.w,
                width: double.infinity,
                color: AppColors.hintText,
              ),
              SizedBox(height: 16.h),
              // Confirmation Message
              Text(
                'Are you sure you want to logout?',
                style: TextStyle(
                  fontSize: 16.sp,
                  color: AppColors.hintText,
                  fontWeight: FontWeight.w500,
                ),
              ),
              SizedBox(height: 24.h),
              // Buttons Row
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  SecondaryButton(
                    text: 'Cancel',
                    width: (1.sw - 40.w - 18.w) / 2,
                    color: AppColors.primary,
                    onTap: () {
                      Navigator.of(context).pop();
                    },
                    borderRadius: BorderRadius.circular(36.r),
                  ),
                  SizedBox(width: 18.w),
                  PrimaryButton(
                    text: 'Confirm',
                    width: (1.sw - 40.w - 18.w) / 2,
                    borderRadius: BorderRadius.circular(36.r),
                    onTap: () async {
                      final authProvider = context.read<AuthProvider>();
                      authProvider.resetLogOutState();
                      authProvider.logOut().then((value) {
                        if (value) {
                          myRoutes.go(CustomRouts.signIn);
                        } else {
                          if (authProvider.logOutErrorMessage.isNotEmpty) {
                            utils.showCustomToast(
                              text: authProvider.logOutErrorMessage,
                              toastType: utils.ToastTypesInfo(
                                utils.ToastTypes.error,
                              ),
                            );
                          }
                        }
                      });

                      myRoutes.go(CustomRouts.signIn);
                    },
                  ),
                ],
              ),
              SizedBox(height: 16),
            ],
          ),
        );
      },
    );
  }
}
