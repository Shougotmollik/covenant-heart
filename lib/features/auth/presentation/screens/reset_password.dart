import 'package:christian_dating_app/features/auth/presentation/provider/auth_provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import '../../../../core/constants/app_colors.dart';
import 'package:christian_dating_app/routes.dart';
import 'package:christian_dating_app/widgets/input_field_v_two.dart';
import 'package:christian_dating_app/widgets/primary_app_bar.dart';
import 'package:christian_dating_app/widgets/primary_button.dart';
import 'package:christian_dating_app/utils.dart' as utils;



class ResetPassword extends StatefulWidget {

  const ResetPassword({super.key});

  @override
  State<ResetPassword> createState() => _ResetPasswordState();
}

class _ResetPasswordState extends State<ResetPassword> {
  final TextEditingController _newPasswordController = TextEditingController();
  final TextEditingController _confirmPasswordController = TextEditingController();

  @override
  void dispose() {
    _newPasswordController.dispose();
    _confirmPasswordController.dispose();
    super.dispose();
  }

  String? _passwordError;
  String? _confirmPasswordError;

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

    if (_confirmPasswordController.text!=_newPasswordController.text) {
      setState(() {
        _confirmPasswordError = 'Password doesn\'t match.';
      });

      Future.delayed(const Duration(seconds: 2), () {
        setState(() {
          _confirmPasswordError = null;
        });
      });

      return;
    }
    final authProvider = context.read<AuthProvider>();
    await  authProvider
        .resetPassword( _newPasswordController.text)
        .then((_) {
      if (authProvider.resetPasswordSuccessMessage.isNotEmpty) {
        if (mounted) {
          utils.showCustomToast(text: authProvider.resetPasswordSuccessMessage, toastType: utils.ToastTypesInfo(utils.ToastTypes.success));
          authProvider.resetResetPasswordSuccessState();
         context.go(CustomRouts.signIn);
        }
      } else if (authProvider.resetPasswordErrorMessage.isNotEmpty) {
        if (mounted) {
          utils.showCustomToast(text: authProvider.resetPasswordErrorMessage);
          authProvider.resetResetPasswordState();
        }
      }
    });

  }

  @override
  Widget build(BuildContext context) {
    final authProvider=context.watch<AuthProvider>();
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
              loading: authProvider.resetPasswordLoading,
            ),
            SizedBox(height: 40.h),
          ],
        ),
      ),
    );
  }
}
