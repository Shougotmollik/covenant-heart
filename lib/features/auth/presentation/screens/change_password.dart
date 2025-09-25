import 'package:christian_dating_app/features/auth/data/model/change_password_dto.dart';
import 'package:christian_dating_app/widgets/input_field_v_two.dart';
import 'package:christian_dating_app/widgets/primary_app_bar.dart';
import 'package:christian_dating_app/widgets/primary_button.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';

import '../../../../core/constants/app_colors.dart';
import '../../../../utils.dart' as utils;
import '../provider/auth_provider.dart';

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
    _currentPasswordController.dispose();
    _newPasswordController.dispose();
    _confirmPasswordController.dispose();
    super.dispose();
  }


  String? _oldPasswordError;
  String?  _newPasswordError;
  String? _confirmPasswordError;







  @override
  Widget build(BuildContext context) {
    final authProvider = context.watch<AuthProvider>();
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
                error:  _oldPasswordError,
              ),
              SizedBox(height: 18.h),
              InputFieldVTwo(
                hintText: 'Enter your new password',
                controller: _newPasswordController,
                title: 'New Password',
                error: _newPasswordError,
              ),
              SizedBox(height: 18.h),
              InputFieldVTwo(
                hintText: 'Enter your password again',
                controller: _confirmPasswordController,
                title: 'Confirm Password',
                error: _confirmPasswordError,
              ),
              SizedBox(height: 48.h),
              PrimaryButton(
                text: 'Update',
                loading: authProvider.changePasswordLoading,
                onTap: () {



                  if (_currentPasswordController.text.isEmpty) {
                    setState(() {
                      _oldPasswordError = '* Please enter your current password';
                    });

                    Future.delayed(const Duration(seconds: 2), () {
                      setState(() {
                        _oldPasswordError = null;
                      });
                    });

                    return;
                  }

                  if (_newPasswordController.text==_currentPasswordController.text) {
                    setState(() {
                      _newPasswordError = 'New password cannot be the same';
                    });

                    Future.delayed(const Duration(seconds: 2), () {
                      setState(() {
                        _newPasswordError = null;
                      });
                    });

                    return;
                  }


                  if (_newPasswordController.text.isEmpty) {
                    setState(() {
                      _newPasswordError = 'Please enter your new password';
                    });

                    Future.delayed(const Duration(seconds: 2), () {
                      setState(() {
                        _newPasswordError = null;
                      });
                    });

                    return;
                  }

                  if (_confirmPasswordController.text.isEmpty) {
                    setState(() {
                      _confirmPasswordError = 'Please confirm your new password';
                    });

                    Future.delayed(const Duration(seconds: 2), () {
                      setState(() {
                        _confirmPasswordError = null;
                      });
                    });

                    return;
                  }

                  if (_newPasswordController.text != _confirmPasswordController.text) {
                    setState(() {
                      _confirmPasswordError = 'Passwords do not match';
                    });

                    Future.delayed(const Duration(seconds: 2), () {
                      setState(() {
                        _confirmPasswordError = null;
                      });
                    });

                    return;
                  }

                  final authProvider = context.read<AuthProvider>();

                  ChangePasswordDto changePasswordDto = ChangePasswordDto(
                    oldPassword: _currentPasswordController.text,
                    newPassword: _newPasswordController.text,
                    confirmPassword: _confirmPasswordController.text,
                  );

                  authProvider.resetChangePasswordState();
                  authProvider.changePassword(changePasswordDto).then((value) {


                    if (authProvider.changePasswordSuccessMessage.isNotEmpty) {
                      if (mounted) {
                        utils.showCustomToast(text: 'Password changed successfully',toastType: utils.ToastTypesInfo(utils.ToastTypes.success));
                        context.pop();
                      }
                    } else if (authProvider.changePasswordErrorMessage.isNotEmpty) {
                      if (mounted) {
                        utils.showCustomToast(text: authProvider.changePasswordErrorMessage,toastType: utils.ToastTypesInfo(utils.ToastTypes.error));
                        authProvider.resetChangePasswordState();
                      }
                    }


                  },);















                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
