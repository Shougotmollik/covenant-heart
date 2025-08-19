import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_otp_text_field/flutter_otp_text_field.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:christian_dating_app/constants/app_colors.dart';
import 'package:christian_dating_app/routes.dart';
import 'package:christian_dating_app/widgets/primary_app_bar.dart';
import 'package:christian_dating_app/widgets/primary_button.dart';
import 'package:christian_dating_app/utils.dart' as utils;
import 'package:shared_preferences/shared_preferences.dart';

class SignUpVerification extends ConsumerStatefulWidget {
  final String emailAddress;
  const SignUpVerification({super.key, required this.emailAddress});

  @override
  ConsumerState<SignUpVerification> createState() => _SignUpVerificationState();
}

class _SignUpVerificationState extends ConsumerState<SignUpVerification> {
  String? otp;
  bool canSendCodeAgain = false;
  int _secondCounter = 59;
  int _minuteCounter = 1;
  bool _verifying = false;
  Timer? _timer;

  @override
  void initState() {
    super.initState();
    startTimer();
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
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
    if (otp == null || otp!.length != 4) {
      utils.showCustomToast(text: 'Please enter the verification code');
      return;
    }

    setState(() {
      _verifying = true;
    });

    // final response = await utils.CustomHttp.patch(
    //   endpoint: '/auth/verify-user',
    //   needAuth: false,
    //   body: {"email": widget.emailAddress, "otp": otp},
    // );

    // if (response.statusCode == 200) {
    //   SharedPreferences localStorage = await SharedPreferences.getInstance();
    //   final Map<String, dynamic> data = response.data;

    //   localStorage.setString('access_token', data['accessToken']);
    //   localStorage.setString('refresh_token', data['refreshToken']);
    //   localStorage.setInt(
    //     'access_token_valid_till',
    //     data['decodedData']['exp'],
    //   );
    //   final role = data['decodedData']['userRole'];
    //   localStorage.setString('role', role);
    //   localStorage.setString('user_id', data['decodedData']['userId']);

    //   if (role == "USER") {
    //     // myRoutes.push(CustomRouts.carInformation);
    //     Get.offNamed(CustomRouts.carInformation);
    //   } else {
    //     // myRoutes.push(CustomRouts.mechanicInformation);
    //     Get.offNamed(CustomRouts.mechanicInformation);
    //   }
    // }

    //TODO:
    // myRoutes.push(CustomRouts.)

    setState(() {
      _verifying = false;
    });
  }

  void resendCode() async {
    await utils.CustomHttp.patch(
      needAuth: false,
      endpoint: '/auth/resend-code',
      body: {"email": widget.emailAddress},
    );
  }

  @override
  Widget build(BuildContext context) {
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
                numberOfFields: 4,
                cursorColor: AppColors.text,
                fillColor: AppColors.surface,
                filled: true,
                focusedBorderColor: AppColors.border,
                enabledBorderColor: AppColors.border,
                showFieldAsBox: true,
                borderRadius: BorderRadius.circular(8.r),
                fieldWidth: 70,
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
              SizedBox(height: 138.h),
              PrimaryButton(
                text: 'Confirm Code',
                onTap: verify,
                loading: _verifying,
              ),
              SizedBox(height: 80.h),
            ],
          ),
        ),
      ),
    );
  }
}
