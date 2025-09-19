import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:christian_dating_app/routes.dart';
import 'package:christian_dating_app/widgets/input_field_v_two.dart';
import 'package:christian_dating_app/widgets/primary_app_bar.dart';
import 'package:christian_dating_app/widgets/primary_button.dart';
import 'package:christian_dating_app/utils.dart' as utils;
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import '../../../../core/constants/app_colors.dart';
import '../provider/auth_provider.dart';
import 'enter_code.dart';

class EnterEmail extends StatefulWidget {
  const EnterEmail({super.key});

  @override
  State<EnterEmail> createState() => _EnterEmailState();
}

class _EnterEmailState extends State<EnterEmail> {

  final TextEditingController _emailController = TextEditingController(text: "zihad@gmail.com");

  @override
  void dispose() {
    _emailController.dispose();
    super.dispose();
  }
  String? _emailError;



  void _confirmEmail() async {
    if (_emailController.text.isEmpty) {
      setState(() {
        _emailError = '* Please enter your email address.';
      });

      Future.delayed(const Duration(seconds: 2), () {
        setState(() {
          _emailError = null;
        });
      });

      return;
    }

    if (!utils.isValidEmail(_emailController.text)) {
      setState(() {
        _emailError = '* Please enter a valid email address';
      });

      Future.delayed(const Duration(seconds: 2), () {
        setState(() {
          _emailError = null;
        });
      });

      return;
    }
    final authProvider = context.read<AuthProvider>();
    await authProvider.forgotPassword(_emailController.text).then((_) {
      if (authProvider.forgotPasswordUserID.isNotEmpty) {
        if (mounted) {
          utils.showCustomToast(text: "Otp sent successfully",toastType: utils.ToastTypesInfo(utils.ToastTypes.success));
          context.replace(
            CustomRouts.forgotPasswordEnterCode,
            extra: {'emailAddress': _emailController.text, 'userID': authProvider.forgotPasswordUserID},
          );


        }
      } else if (authProvider.forgotPasswordErrorMessage.isNotEmpty) {
        if (mounted) {
          utils.showCustomToast(text: authProvider.uploadImageErrorMessage,toastType: utils.ToastTypesInfo(utils.ToastTypes.error));
          authProvider.resetForgotPasswordState();
        }
      }
    });

  }

  @override
  Widget build(BuildContext context) {
    final authProvider = context.watch<AuthProvider>();
    return Scaffold(
      backgroundColor: AppColors.surface,
      resizeToAvoidBottomInset: true,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: EdgeInsets.symmetric(horizontal: 18.w),
          child: ConstrainedBox(
            constraints: BoxConstraints(
              minHeight:
                  MediaQuery.of(context).size.height -
                  MediaQuery.of(context).viewPadding.top,
            ),
            child: IntrinsicHeight(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  PrimaryAppBar(title: 'Verify Your Email'),
                  Text(
                    'We\'ll send a code to your email for verification.',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      color: AppColors.hintText,
                      fontSize: 16.sp,
                      fontWeight: FontWeight.w400,
                      height: 1.5,
                    ),
                  ),
                  SizedBox(height: 18.h),
                  InputFieldVTwo(
                    title: 'Email',
                    hintText: 'Enter your email address',
                    controller: _emailController,
                    error: _emailError,
                  ),
                  SizedBox(height: 40.h),
                  const Spacer(),
                  PrimaryButton(
                    text: 'Continue',
                    onTap: _confirmEmail,
                    loading: authProvider.forgotPasswordLoading,
                  ),
                  SizedBox(height: 40.h),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
