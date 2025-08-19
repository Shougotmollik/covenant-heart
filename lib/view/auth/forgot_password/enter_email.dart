import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:christian_dating_app/constants/app_colors.dart';
import 'package:christian_dating_app/routes.dart';
import 'package:christian_dating_app/widgets/input_field_v_two.dart';
import 'package:christian_dating_app/widgets/primary_app_bar.dart';
import 'package:christian_dating_app/widgets/primary_button.dart';
import 'package:christian_dating_app/utils.dart' as utils;

class EnterEmail extends StatefulWidget {
  const EnterEmail({super.key});

  @override
  State<EnterEmail> createState() => _EnterEmailState();
}

class _EnterEmailState extends State<EnterEmail> {
  final TextEditingController _emailController = TextEditingController();

  @override
  void dispose() {
    _emailController.dispose();
    super.dispose();
  }

  String? _emailError;

  bool _isLoading = false;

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

    setState(() {
      _isLoading = true;
    });

    // final response = await utils.CustomHttp.patch(
    //   endpoint: '/auth/forgot-password-request',
    //   body: {'email': _emailController.text},
    //   needAuth: false,
    // );

    // setState(() {
    //   _isLoading = false;
    // });

    // if (response.statusCode != 200) return;

    myRoutes.push(
      '${CustomRouts.forgotPasswordEnterCode}?email=${_emailController.text}',
    );
    // Get.toNamed(
    //   '${CustomRouts.forgotPasswordEnterCode}?email=${_emailController.text}',
    // );
  }

  @override
  Widget build(BuildContext context) {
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
                  const Spacer(),
                  Text(
                    'We\'ll send a code to your email for verification.',
                    textAlign: TextAlign.start,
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
                    loading: _isLoading,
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
