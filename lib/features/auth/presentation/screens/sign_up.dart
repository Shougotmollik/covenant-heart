import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:christian_dating_app/routes.dart';
import 'package:christian_dating_app/widgets/input_field_v_two.dart';
import 'package:christian_dating_app/widgets/primary_button.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../utils.dart' as utils;
import '../../data/model/sign_up_request_dto.dart';
import '../provider/auth_provider.dart';




class SignUpScreen extends StatefulWidget {
  const SignUpScreen({super.key});

  @override
  State<SignUpScreen> createState() => _SignUpScreenState();
}

class _SignUpScreenState extends State<SignUpScreen> {
  final TextEditingController _nameController = TextEditingController(text: "Zihad");
  final TextEditingController _emailController = TextEditingController(text: "zihad@gmail.com");
  final TextEditingController _passwordController = TextEditingController(text: "344133");
  final TextEditingController _confirmPasswordController = TextEditingController(text: "344133");
  final _formKey = GlobalKey<FormState>();

  late final TapGestureRecognizer _termsRecognizer;
  late final TapGestureRecognizer _privacyRecognizer;

  bool _termsAgreed = false;

  String? _nameError;
  String? _emailError;
  String? _passwordError;
  String? _confirmPasswordError;

  @override
  void initState() {
    _termsRecognizer = TapGestureRecognizer()
      ..onTap = () {
        context.push(CustomRouts.termsServices);
      };
    _privacyRecognizer = TapGestureRecognizer()
      ..onTap = () {
        context.push(CustomRouts.privacyPolicy);
      };
    super.initState();
  }

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    _passwordController.dispose();
    _confirmPasswordController.dispose();
    super.dispose();
  }

  void _signUp( BuildContext context) async {

    if (_nameController.text.isEmpty) {
      setState(() {
        _nameError = '* Please enter your name';
      });

      Future.delayed(const Duration(seconds: 2), () {
        setState(() {
          _nameError = null;
        });
      });

      return;
    }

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

    if (!_termsAgreed) {
      utils.showCustomToast(
        text: 'Please agree to the terms and conditions to continue',
      );
      return;
    }


    SignUpDto signUpRequestDto = SignUpDto(
      fullName:  _nameController.text,
      emailAddress: _emailController.text.trim(),
      password: _passwordController.text,
      confirmPassword: _confirmPasswordController.text

    );


    final authProvider = context.read<AuthProvider>();
    await authProvider.signUp(signUpRequestDto).then((_) {

      if(authProvider.signUpErrorMessage.isNotEmpty){
        if(mounted){
          utils.showCustomToast(
            text: authProvider.signUpErrorMessage,
          );
        }
        authProvider.resetSignUpState();

      }else{
          if(mounted){
            utils.showCustomToast(text: "Sign Up Successfully",toastType: utils.ToastTypesInfo(utils.ToastTypes.success));
            context.push( CustomRouts.verifyUser);
          }
      }
    },);



  }





  @override
  Widget build(BuildContext context) {
    final authProvider = context.watch<AuthProvider>();
    return Scaffold(
      backgroundColor: AppColors.surface,
      resizeToAvoidBottomInset: true,
      body: SingleChildScrollView(
        padding: EdgeInsets.symmetric(horizontal: 18.w),
        child: Form(
          key:_formKey,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.end,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(height: 72.h),
              Text(
                'Create a new Account',
                style: TextStyle(
                  color: AppColors.text,
                  fontSize: 32.sp,
                  fontWeight: FontWeight.w700,
                ),
              ),
              SizedBox(height: 48.h),
              InputFieldVTwo(
                hintText: 'Enter name...',
                controller: _nameController,
                error: _nameError,
                title: 'Name',
              ),
              SizedBox(height: 16.h),
              InputFieldVTwo(
                hintText: 'Enter email...',
                controller: _emailController,
                error: _emailError,
                title: 'Email',
              ),
              SizedBox(height: 16.h),
              InputFieldVTwo(
                hintText: 'Enter password...',
                controller: _passwordController,
                error: _passwordError,
                title: 'Password',
                isPasswordField: true,
              ),
              SizedBox(height: 16.h),
              InputFieldVTwo(
                hintText: 'Enter password...',
                controller: _confirmPasswordController,
                error: _confirmPasswordError,
                title: 'Confirm Password',
                isPasswordField: true,
              ),
              SizedBox(height: 12.h),
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SizedBox(
                    width: 24.w,
                    height: 24.w,
                    child: Checkbox(
                      splashRadius: 0,
                      visualDensity: VisualDensity(horizontal: 0, vertical: 0),
                      activeColor: AppColors.primary,
                      side: BorderSide(color: AppColors.primary, width: 1.5),
                      value: _termsAgreed,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(4.r),
                      ),
                      onChanged: (value) {
                        setState(() {
                          _termsAgreed = value!;
                        });
                      },
                    ),
                  ),
                  SizedBox(width: 8.w),
                  Expanded(
                    child: RichText(
                      textAlign: TextAlign.start,
                      text: TextSpan(
                        children: [
                          TextSpan(
                            text: 'I agree with ',
                            style: TextStyle(
                              color: AppColors.textSecondary,
                              fontSize: 16.sp,
                            ),
                          ),
                          TextSpan(
                            text: 'Terms of Use ',
                            style: TextStyle(
                              color: AppColors.primary,
                              fontSize: 16.sp,
                            ),
                            recognizer: _termsRecognizer,
                          ),
                          TextSpan(
                            text: 'and ',
                            style: TextStyle(
                              color: AppColors.textSecondary,
                              fontSize: 16.sp,
                            ),
                          ),
                          TextSpan(
                            text: 'Privacy Policy',
                            style: TextStyle(
                              color: AppColors.primary,
                              fontSize: 16.sp,
                            ),
                            recognizer: _privacyRecognizer,
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
              SizedBox(height: 40.h),
              PrimaryButton(text: 'Sign Up', loading: authProvider.signUpLoading, onTap: () => _signUp(context),),
              SizedBox(height: 18.h),
              Row(
                mainAxisSize: MainAxisSize.max,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    'Already have an account?',
                    style: TextStyle(
                      color: AppColors.textSecondary,
                      fontSize: 16.sp,
                    ),
                  ),
                  SizedBox(width: 8.w),
                  GestureDetector(
                    onTap: () {
                      myRoutes.push(CustomRouts.signIn);
                    },
                    child: Text(
                      'Sign In',
                      style: TextStyle(
                        color: AppColors.primary,
                        fontSize: 16.sp,
                        fontWeight: FontWeight.w600,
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
