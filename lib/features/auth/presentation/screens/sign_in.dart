import 'package:christian_dating_app/features/auth/presentation/provider/auth_provider.dart';
import 'package:christian_dating_app/features/auth/presentation/screens/complete_profile.dart';
import 'package:christian_dating_app/features/home/presentation/provider/home_provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import '../../../../core/constants/app_colors.dart';
import 'package:christian_dating_app/routes.dart';
import 'package:christian_dating_app/widgets/input_field_v_two.dart';
import 'package:christian_dating_app/widgets/primary_button.dart';
import 'package:christian_dating_app/utils.dart' as utils;

class SignInScreen extends StatefulWidget {
  const SignInScreen({super.key});

  @override
  State<SignInScreen> createState() => _SignInScreenState();
}

class _SignInScreenState extends State<SignInScreen> {

  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  String? _emailError;
  String? _passwordError;


  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  void _signIn(BuildContext context) async {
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


    final authProvider=context.read<AuthProvider>();
    final homeProvider=context.read<HomeProvider>();
    authProvider.resetSignInState();
    authProvider.signIn(_emailController.text.trim(), _passwordController.text).then((value) {
      if (authProvider.signInResponse != null) {
        if (mounted) {
          if(authProvider.signInResponse!.profileIsComplete==false){
            Navigator.of(context).pushReplacement(MaterialPageRoute(builder: (context) => CompleteProfileScreen(),));
          }else{
            authProvider.retrieveUserProfile().then((value) {
              // homeProvider.getAdvertisement();
              context.go(CustomRouts.home);
            },);
          }
        }
      } else if (authProvider.signInErrorMessage.isNotEmpty) {
        if (mounted) {
          utils.showCustomToast(text: authProvider.signInErrorMessage,toastType: utils.ToastTypesInfo(utils.ToastTypes.error));
          authProvider.resetSignInState();
        }
      }
    },);



  }

  @override
  Widget build(BuildContext context) {
    final authProvider=context.watch<AuthProvider>();

    return Scaffold(
      backgroundColor: AppColors.surface,
      resizeToAvoidBottomInset: true,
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
                  fontSize: 30.sp,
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
                      context.push(CustomRouts.forgotPasswordEnterEmail);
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
              SizedBox(height: 10.h),
              PrimaryButton(
                text: 'Sign In',
                onTap: () {
                  _signIn(context);

                },
                loading: authProvider.signInLoading || authProvider.retrieveUserModelLoading,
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
                      context.push(CustomRouts.signUp);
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
