import 'package:christian_dating_app/constants/app_colors.dart';
import 'package:christian_dating_app/routes.dart';
import 'package:christian_dating_app/widgets/input_field_v_two.dart';
import 'package:christian_dating_app/widgets/primary_button.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class CompleteProfileScreen extends StatefulWidget {
  const CompleteProfileScreen({super.key});

  @override
  State<CompleteProfileScreen> createState() => _CompleteProfileScreenState();
}

class _CompleteProfileScreenState extends State<CompleteProfileScreen> {
  TextEditingController _nameController = TextEditingController();
  TextEditingController _aboutController = TextEditingController();
  TextEditingController _hobbiesController = TextEditingController();
  TextEditingController _ageController = TextEditingController();
  TextEditingController _locationController = TextEditingController();

  @override
  void dispose() {
    _nameController.dispose();
    _aboutController.dispose();
    _hobbiesController.dispose();
    _ageController.dispose();
    _locationController.dispose();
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
              SafeArea(
                child: Text(
                  'Complete Your Profile',
                  style: TextStyle(
                    color: AppColors.text,
                    fontSize: 26.sp,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
              InputFieldVTwo(
                hintText: 'Enter your name...',
                title: 'Full Name',
                controller: _nameController,
              ),
              SizedBox(height: 24.h),
              InputFieldVTwo(
                hintText: 'Write about you...',
                title: 'About Me',
                controller: _aboutController,
                minLines: 4,
                maxLines: 4,
              ),
              SizedBox(height: 24.h),
              InputFieldVTwo(
                hintText: 'Enter your name...',
                title: 'Hobbies',
                controller: _nameController,
              ),
              SizedBox(height: 24.h),
              InputFieldVTwo(
                hintText: 'Enter your age',
                title: 'Age',
                controller: _nameController,
              ),
              SizedBox(height: 24.h),
              InputFieldVTwo(
                hintText: 'City, State',
                title: 'Location',
                controller: _nameController,
              ),
              SizedBox(height: 72.h),
              PrimaryButton(
                text: 'Continue',
                onTap: () {
                  myRoutes.push(CustomRouts.completePreference);
                },
              ),
              SizedBox(height: 72.h),
            ],
          ),
        ),
      ),
    );
  }
}
