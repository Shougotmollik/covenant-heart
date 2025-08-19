import 'package:christian_dating_app/constants/app_colors.dart';
import 'package:christian_dating_app/widgets/custom_dropdown.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class CompletePreferenceScreen extends StatefulWidget {
  const CompletePreferenceScreen({super.key});

  @override
  State<CompletePreferenceScreen> createState() =>
      _CompletePreferenceScreenState();
}

class _CompletePreferenceScreenState extends State<CompletePreferenceScreen> {
  Widget _titleWidget(String text) {
    return Padding(
      padding: EdgeInsets.only(bottom: 4.h),
      child: Text(
        text,
        style: TextStyle(
          color: AppColors.text,
          fontWeight: FontWeight.w600,
          fontSize: 18.sp,
        ),
      ),
    );
  }

  String _selectedSmokingOption = 'Select';
  List<String> _smokingOptions = ['Select'];

  String _selectedDrinkingOption = 'Select';
  List<String> _drinkingOptions = ['Select'];

  RangeValues ageRange = RangeValues(24, 30);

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
              SafeArea(bottom: false, child: SizedBox(height: 36.h)),
              Text(
                'Lifestyle Preferences',
                style: TextStyle(
                  color: AppColors.text,
                  fontSize: 26.sp,
                  fontWeight: FontWeight.w700,
                ),
              ),
              SizedBox(height: 36.h),
              Row(
                children: [
                  Expanded(
                    child: Container(
                      width: double.infinity,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          _titleWidget('Smoking'),
                          CustomDropDown(
                            selectedOption: _selectedSmokingOption,
                            options: _smokingOptions,
                          ),
                        ],
                      ),
                    ),
                  ),
                  SizedBox(width: 12.w),
                  Expanded(
                    child: Container(
                      width: double.infinity,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          _titleWidget('Drinking'),
                          CustomDropDown(
                            selectedOption: _selectedDrinkingOption,
                            options: _drinkingOptions,
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
              SizedBox(height: 24.h),
              _titleWidget('Faith Level'),
              CustomDropDown(
                selectedOption: _selectedSmokingOption,
                options: _smokingOptions,
              ),
              SizedBox(height: 24.h),
              _titleWidget('Faith & Church'),
              CustomDropDown(
                selectedOption: _selectedSmokingOption,
                options: _smokingOptions,
              ),
              SizedBox(height: 24.h),
              _titleWidget('Relational Intentions'),
              CustomDropDown(
                selectedOption: _selectedSmokingOption,
                options: _smokingOptions,
              ),
              SizedBox(height: 24.h),
              _titleWidget('Fashion Style'),
              CustomDropDown(
                selectedOption: _selectedSmokingOption,
                options: _smokingOptions,
              ),
              SizedBox(height: 24.h),
              _titleWidget('Physical Activity'),
              CustomDropDown(
                selectedOption: _selectedSmokingOption,
                options: _smokingOptions,
              ),

              SizedBox(height: 8.h),
              RangeSlider(
                values: ageRange,
                min: 21,
                max: 68,
                labels: RangeLabels(
                  '${ageRange.start.round()}',
                  '${ageRange.end.round()}',
                ),
                activeColor: AppColors.primary,
                inactiveColor: Colors.grey.withOpacity(0.3),
                onChanged: (RangeValues values) =>
                    setState(() => ageRange = values), 
              ),
              SizedBox(height: 16.h),
            ],
          ),
        ),
      ),
    );
  }
}
