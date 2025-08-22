import 'package:christian_dating_app/constants/app_colors.dart';
import 'package:christian_dating_app/widgets/input_field_v_two.dart';
import 'package:christian_dating_app/widgets/primary_app_bar.dart';
import 'package:christian_dating_app/widgets/primary_button.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class ChangePasswordScreen extends StatefulWidget {
  const ChangePasswordScreen({super.key});

  @override
  State<ChangePasswordScreen> createState() => _ChangePasswordScreenState();
}

class _ChangePasswordScreenState extends State<ChangePasswordScreen> {
  TextEditingController _currentPasswordController = TextEditingController();
  TextEditingController _newPasswordController = TextEditingController();
  TextEditingController _confirmPasswordController = TextEditingController();

  @override
  void initState() {
    super.initState();
  }

  @override
  void dispose() {
    _confirmPasswordController.dispose();
    _newPasswordController.dispose();
    _confirmPasswordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        width: double.infinity,
        height: double.infinity,
        color: AppColors.surface,
        padding: EdgeInsets.symmetric(horizontal: 20.w),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              PrimaryAppBar(title: 'Change Password'),
              SizedBox(height: 36.h),
              InputFieldVTwo(
                hintText: 'Enter your current password',
                controller: _currentPasswordController,
                title: 'Current Password',
              ),
              SizedBox(height: 18.h),
              InputFieldVTwo(
                hintText: 'Enter your new password',
                controller: _newPasswordController,
                title: 'New Password',
              ),
              SizedBox(height: 18.h),
              InputFieldVTwo(
                hintText: 'Enter your password again',
                controller: _confirmPasswordController,
                title: 'Confirm Password',
              ),
              SizedBox(height: 48.h),
              PrimaryButton(text: 'Update'),
            ],
          ),
        ),
      ),
    );
  }
}
