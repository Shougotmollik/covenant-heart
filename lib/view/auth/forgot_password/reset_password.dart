import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:christian_dating_app/constants/app_colors.dart';
import 'package:christian_dating_app/routes.dart';
import 'package:christian_dating_app/widgets/input_field_v_two.dart';
import 'package:christian_dating_app/widgets/primary_app_bar.dart';
import 'package:christian_dating_app/widgets/primary_button.dart';
import 'package:christian_dating_app/utils.dart' as utils;

class ResetPassword extends StatefulWidget {
  final String token;
  const ResetPassword({super.key, required this.token});

  @override
  State<ResetPassword> createState() => _ResetPasswordState();
}

class _ResetPasswordState extends State<ResetPassword> {
  final TextEditingController _newPasswordController = TextEditingController();
  final TextEditingController _confirmPasswordController =
      TextEditingController();

  @override
  void dispose() {
    _newPasswordController.dispose();
    _confirmPasswordController.dispose();
    super.dispose();
  }

  String? _passwordError;
  String? _confirmPasswordError;
  bool _isLoading = false;

  void _updatePassword() async {
    if (_newPasswordController.text.isEmpty) {
      setState(() {
        _passwordError = '* Please enter new password.';
      });

      Future.delayed(const Duration(seconds: 2), () {
        setState(() {
          _passwordError = null;
        });
      });

      return;
    }

    if (_confirmPasswordController.text.isEmpty) {
      setState(() {
        _confirmPasswordError = '* Please enter confirm password.';
      });

      Future.delayed(const Duration(seconds: 2), () {
        setState(() {
          _confirmPasswordError = null;
        });
      });

      return;
    }

    setState(() {
      _isLoading = true;
    });

    // final response = await utils.CustomHttp.patch(
    //   endpoint: '/auth/reset-password',
    //   body: {
    //     "new_password": _newPasswordController.text,
    //     "confirm_password": _confirmPasswordController.text,
    //   },
    //   headers: {"Authorization": 'Bearer ${widget.token}'},
    //   needAuth: false,
    // );

    // setState(() {
    //   _isLoading = false;
    // });

    // if (response.statusCode != 200) return;

    showDialog(
      context: context,
      builder: (BuildContext context) {
        return CustomDialogue(
          title: 'Congratulations!',
          subTitle:
              'Your account is ready to use. You will be redirected to the Home page in a few seconds..',
        );
      },
    );

    Future.delayed(const Duration(seconds: 2), () {
      myRoutes.push(CustomRouts.signIn);
      // Get.offAllNamed(CustomRouts.signIn);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.surface,
      resizeToAvoidBottomInset: true, // Optional: Usually true by default
      body: Container(
        width: double.infinity,
        height: double.infinity,
        padding: EdgeInsets.symmetric(horizontal: 18.w),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            PrimaryAppBar(title: 'Reset Password'),
            SizedBox(height: 24.h),
            Text(
              'Set a new strong password',
              style: TextStyle(
                color: AppColors.text,
                fontSize: 18.sp,
                fontWeight: FontWeight.w400,
                height: 1.5,
              ),
            ),
            SizedBox(height: 24.h),
            InputFieldVTwo(
              title: 'New Password',
              hintText: 'Create a new password',
              controller: _newPasswordController,
              isPasswordField: true,
              error: _passwordError,
            ),
            SizedBox(height: 18.h),
            InputFieldVTwo(
              title: 'Confirm Password',
              hintText: 'Re-enter your password',
              isPasswordField: true,
              controller: _confirmPasswordController,
              error: _confirmPasswordError,
            ),
            const Spacer(),
            SizedBox(height: 24.h),
            PrimaryButton(
              text: 'Save New Password',
              onTap: _updatePassword,
              loading: _isLoading,
            ),
            SizedBox(height: 40.h),
          ],
        ),
      ),
    );
  }
}

class CustomDialogue extends StatelessWidget {
  final String title;
  final String subTitle;

  const CustomDialogue({
    super.key,
    required this.title,
    required this.subTitle,
  });

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      contentPadding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 32.h),
      backgroundColor: AppColors.white,
      icon: SvgPicture.asset('assets/icons/success.svg', width: .45.sw),
      content: SizedBox(
        width: 1.sw - 40.w,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            SizedBox(height: 12.h),
            Text(
              title,
              style: TextStyle(
                color: AppColors.text,
                fontSize: 24.sp,
                fontWeight: FontWeight.w500,
              ),
            ),
            SizedBox(height: 12.h),
            Text(
              subTitle,
              style: TextStyle(
                color: AppColors.hintText,
                fontSize: 16.sp,
                fontWeight: FontWeight.w400,
              ),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }
}
