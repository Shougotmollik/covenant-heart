import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:christian_dating_app/constants/app_colors.dart';
import 'package:christian_dating_app/routes.dart';
import 'package:christian_dating_app/widgets/input_field_v_two.dart';
import 'package:christian_dating_app/widgets/primary_button.dart';
import 'package:christian_dating_app/utils.dart' as utils;
import 'package:shared_preferences/shared_preferences.dart';

class SignInScreen extends ConsumerStatefulWidget {
  const SignInScreen({super.key});

  @override
  ConsumerState<SignInScreen> createState() => _SignInScreenState();
}

class _SignInScreenState extends ConsumerState<SignInScreen> {
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();

  String? _emailError;
  String? _passwordError;
  bool _isLoading = false;

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  void _signIn() async {
    if (_emailController.text.isEmpty) {
      setState(() {
        _emailError = '* Please enter your email address';
      });

      Future.delayed(const Duration(seconds: 2), () {
        setState(() {
          _emailError = null;
        });
      });

      return;
    }

    if (_passwordController.text.isEmpty) {
      setState(() {
        _passwordError = '* Please enter your password';
      });

      Future.delayed(const Duration(seconds: 2), () {
        setState(() {
          _passwordError = null;
        });
      });

      return;
    }

    setState(() {
      _isLoading = true;
    });

    // final response = await utils.CustomHttp.post(
    //   endpoint: '/auth/login',
    //   needAuth: false,
    //   body: {
    //     "email": _emailController.text,
    //     "password": _passwordController.text,
    //   },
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
    //   localStorage.setBool('initial_profile_update', true);

    //   if (role == "USER") {
    //     Get.offAllNamed(CustomRouts.userHome);
    //   } else {
    //     // myRoutes.push(CustomRouts.mechanicHome);
    //     Get.offAllNamed(CustomRouts.mechanicHome);
    //   }
    // }

    setState(() {
      _isLoading = false;
    });

    myRoutes.push(CustomRouts.home);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.surface,
      resizeToAvoidBottomInset:
          true, // This helps auto adjust the screen with keyboard
      body: Container(
        width: double.infinity,
        height: double.infinity,
        padding: EdgeInsets.symmetric(horizontal: 20.w),
        child: SingleChildScrollView(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.end,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(height: 148.h),
              Text(
                'Sign In Now',
                style: TextStyle(
                  color: AppColors.text,
                  fontSize: 36.sp,
                  fontWeight: FontWeight.w600,
                ),
              ),
              SizedBox(height: 48.h),
              InputFieldVTwo(
                hintText: 'Enter email...',
                controller: _emailController,
                title: 'Email',
                error: _emailError,
              ),
              SizedBox(height: 16.h),
              InputFieldVTwo(
                hintText: 'Enter password...',
                controller: _passwordController,
                title: 'Password',
                isPasswordField: true,
                error: _passwordError,
              ),
              SizedBox(height: 12.h),
              Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  GestureDetector(
                    onTap: () {
                      myRoutes.push(CustomRouts.forgotPasswordEnterEmail);
                    },
                    child: Text(
                      'Forgot Password?',
                      style: TextStyle(
                        color: AppColors.primary,
                        fontSize: 16.sp,
                        fontWeight: FontWeight.w400,
                      ),
                    ),
                  ),
                ],
              ),
              SizedBox(height: 40.h),
              PrimaryButton(
                text: 'Sign In',
                onTap: _signIn,
                loading: _isLoading,
              ),
              SizedBox(height: 24.h),
              Row(
                mainAxisSize: MainAxisSize.max,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    'Don\'t have an account?',
                    style: TextStyle(
                      color: AppColors.hintText,
                      fontSize: 16.sp,
                    ),
                  ),
                  SizedBox(width: 8.w),
                  GestureDetector(
                    onTap: () {
                      myRoutes.push(CustomRouts.signUp);
                    },
                    child: Text(
                      'Sign Up',
                      style: TextStyle(
                        color: AppColors.primary,
                        fontSize: 16.sp,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ),
                ],
              ),
              SizedBox(height: 60.h),
            ],
          ),
        ),
      ),
    );
  }
}
