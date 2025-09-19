import 'dart:async';
import 'package:christian_dating_app/features/auth/presentation/provider/auth_provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_otp_text_field/flutter_otp_text_field.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:christian_dating_app/routes.dart';
import 'package:christian_dating_app/widgets/primary_app_bar.dart';
import 'package:christian_dating_app/widgets/primary_button.dart';
import 'package:christian_dating_app/utils.dart' as utils;
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';

import '../../../../core/constants/app_colors.dart';

class EnterCode extends StatefulWidget {
  final String emailAddress;
  final String userID;
  const EnterCode({super.key, required this.emailAddress, required this.userID});

  @override
  State<EnterCode> createState() => _EnterCodeState();
}

class _EnterCodeState extends State<EnterCode> {
  String? otp;
  bool canSendCodeAgain = false;
  int _secondCounter = 59;
  int _minuteCounter = 1;

  Timer? _timer;

  @override
  void initState() {
    super.initState();
    startTimer();
  }

  void startTimer() {
    setState(() {
      _secondCounter = 59;
      _minuteCounter = 1;
      canSendCodeAgain = false;
    });

    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      setState(() {
        if (_secondCounter == 0 && _minuteCounter == 0) {
          _timer?.cancel();
          canSendCodeAgain = true;
        } else {
          if (_secondCounter == 0) {
            _secondCounter = 59;
            _minuteCounter--;
          } else {
            _secondCounter--;
          }
        }
      });
    });
  }

  void verify() async {
    if (otp == null || otp!.length != 6) {
      utils.showCustomToast(text: 'Please enter valid verification code');
      return;
    }
    final authProvider = context.read<AuthProvider>();

    await authProvider.verifyOtpForgotPassword(widget.userID, otp!).then((
        _) {
      if (authProvider.verifyOtpSecretKey.isNotEmpty) {
        if (mounted) {
          context.replace(CustomRouts.forgotPasswordRestore);
        }
      } else if (authProvider.verifyOtpErrorMessage.isNotEmpty) {
        if (mounted) {
          utils.showCustomToast(text: authProvider.verifyOtpErrorMessage);
          authProvider.resetVerifyOTPState();
        }
      }
    });


  }

  void resendCode() async {
    final authProvider = context.read<AuthProvider>();

    await authProvider.resendOTP(widget.userID).then((_) {
      if (authProvider.resendOtpSuccessMessage.isNotEmpty) {
        if (mounted) {
          utils.showCustomToast(text: "Otp resend Successfully",toastType: utils.ToastTypesInfo(utils.ToastTypes.success));
          authProvider.resetResendOTPState();
        }
      } else if (authProvider.resendOtpErrorMessage.isNotEmpty) {
        if (mounted) {
          utils.showCustomToast(text: authProvider.resendOtpErrorMessage);
          authProvider.resetResendOTPState();
        }
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final authProvider=context.watch<AuthProvider>();
    return Scaffold(
      backgroundColor: AppColors.surface,
      body: Container(
        width: double.infinity,
        height: double.infinity,
        padding: EdgeInsets.symmetric(horizontal: 20.w),
        child: SingleChildScrollView(
          child: Column(
            children: [
              PrimaryAppBar(title: 'Enter Verification Code'),
              SizedBox(height: 146.h),
              RichText(
                textAlign: TextAlign.center,
                text: TextSpan(
                  children: [
                    TextSpan(
                      text: 'We\'ve sent a verification code to ',
                      style: TextStyle(
                        color: AppColors.text,
                        fontSize: 16.sp,
                        fontWeight: FontWeight.w400,
                        height: 1.5,
                      ),
                    ),
                    TextSpan(
                      text: widget.emailAddress,
                      style: TextStyle(
                        color: AppColors.hintText,
                        fontSize: 16.sp,
                        fontWeight: FontWeight.w400,
                        height: 1.5,
                      ),
                    ),
                    TextSpan(
                      text: '. Enter the below to confirm your account.',
                      style: TextStyle(
                        color: AppColors.text,
                        fontSize: 16.sp,
                        fontWeight: FontWeight.w400,
                        height: 1.5,
                      ),
                    ),
                  ],
                ),
              ),
              SizedBox(height: 24.h),
              OtpTextField(
                numberOfFields: 6,
                cursorColor: AppColors.text,
                fillColor: AppColors.surface,
                filled: true,
                focusedBorderColor: AppColors.border,
                enabledBorderColor: AppColors.border,
                showFieldAsBox: true,
                contentPadding: EdgeInsets.zero,
                borderRadius: BorderRadius.circular(8.r),
                fieldWidth: 40,
                borderWidth: 1.5,
                fieldHeight: 60,
                textStyle: TextStyle(
                  color: AppColors.text,
                  fontSize: 20.sp,
                  fontWeight: FontWeight.w600,
                ),
                onCodeChanged: (String code) {},
                onSubmit: (String verificationCode) {
                  otp = verificationCode;
                },
              ),
              SizedBox(height: 18.h),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  GestureDetector(
                    onTap: () {
                      if (canSendCodeAgain) {
                        startTimer();
                        resendCode();
                      }
                    },
                    child: Text(
                      canSendCodeAgain
                          ? 'Resend Code'
                          : 'Resend Code (${_minuteCounter < 10 ? '0$_minuteCounter' : _minuteCounter}:${_secondCounter < 10 ? '0$_secondCounter' : _secondCounter})',
                      style: TextStyle(
                        fontSize: 13,
                        color: canSendCodeAgain
                            ? AppColors.primary
                            : AppColors.hintText,
                        fontWeight: FontWeight.w400,
                      ),
                    ),
                  ),
                ],
              ),
              SizedBox(height: 20.h),
              PrimaryButton(
                text: 'Confirm Code',
                onTap: verify,
                loading: authProvider.forgotPasswordLoading,
              ),
              SizedBox(height: 80.h),
            ],
          ),
        ),
      ),
    );
  }
}
