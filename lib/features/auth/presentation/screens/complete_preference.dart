import 'dart:developer';

import 'package:go_router/go_router.dart';

import '../../../../core/constants/app_colors.dart';
import 'package:christian_dating_app/routes.dart';
import 'package:christian_dating_app/widgets/custom_dropdown.dart';
import 'package:christian_dating_app/widgets/primary_button.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';

import '../../data/model/complete_profile_model.dart';
import '../provider/auth_provider.dart';
import '../widgets/suggestion_text_formfield.dart';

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

  final _formKey = GlobalKey<FormState>();

  String? _selectedSmokingOption;

  List<String> _smokingOptions = [ 'Regularly', 'Occasionally','Rarely','Never',];

  String? _selectedDrinkingOption;

  List<String> _drinkingOptions =  [ 'Regularly', 'Occasionally','Rarely','Never',];

  String? _selectedPhysicalOption;

  List<String> _physicalOptions = ['Frequently Active','Somewhat Active',"Rarely Active" ,'Inactive'];

  String? _selectedFashionOption;

  List<String> _fashionOptions = ['Casual', 'Formal', 'Trendy', 'Classic'];

  TextEditingController _faithLevelController = TextEditingController();
  TextEditingController _faithCrunchLevelController = TextEditingController();

  List<String> _faithLevelOptions = [
    'Very Strong',
    'Strong',
    'Moderate',
    'Minimal',
    'Exploring',
  ];

  String? _selectedRelationOption;

  List<String> _relationOptions = [
    'Long-Term Dating',
    'Marriage',
    'Friendship',
    'Still Exploring',
  ];


  List<String> _faithChurchOptions = [
    'Christian',
    'Baptist',
    'Evangelical',
    'Lutheran',
    'Methodist',
    'Church Of God Seventh Day',
    'Seventh Day Adventist',
  ];

  RangeValues ageRange = RangeValues(24, 30);

  Widget _dropdownArrow() {
    return Icon(
      Icons.keyboard_arrow_down_rounded,
      size: 24,
      color: AppColors.border,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Container(
          width: double.infinity,
          height: double.infinity,
          color: AppColors.surface,
          padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 10.w),
          child: SingleChildScrollView(
            child: Form(
              key: _formKey,
              child: Column(
                spacing: 10,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Lifestyle Preferences',
                    style: TextStyle(
                      color: AppColors.text,
                      fontSize: 26.sp,
                      fontWeight: FontWeight.w700,
                    ),
                  ),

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
                                icon: _dropdownArrow(),
                                onChanged: (value) {
                                  setState(() {
                                    _selectedSmokingOption = value!;
                                  });
                                },
                                validator: (value) =>
                                    value == null ? 'Select' : null,
                                hintText: Text("Select"),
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
                                icon: _dropdownArrow(),
                                onChanged: (value) {
                                  setState(() {
                                    _selectedDrinkingOption = value!;
                                  });
                                },
                                validator: (value) =>
                                    value == null ? 'Select' : null,
                                hintText: Text("Select"),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                  _titleWidget('Faith Level'),
                  SuggestionTextField(
                    suggestions: _faithLevelOptions,
                    controller: _faithLevelController,
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return 'Select or write';
                      }
                      return null;
                    },
                  ),


                  // CustomDropDown(
                  //   selectedOption: _selectedFaithLevelOption,
                  //   options: _faithLevelOptions,
                  //   icon: _dropdownArrow(),
                  //   onChanged: (value) {
                  //     setState(() {
                  //       _selectedFaithLevelOption = value!;
                  //     });
                  //   },
                  //   validator: (value) => value == null ? 'Select' : null,
                  //   hintText: Text("Select"),
                  // ),


                  _titleWidget('Faith & Church'),
                  // CustomDropDown(
                  //   selectedOption: _selectedFaithChurchOption,
                  //   options: _faithChurchOptions,
                  //   icon: _dropdownArrow(),
                  //   onChanged: (value) {
                  //     setState(() {
                  //       _selectedFaithChurchOption = value!;
                  //     });
                  //   },
                  //   validator: (value) => value == null ? 'Select' : null,
                  //   hintText: Text("Select"),
                  // ),

                  SuggestionTextField(
                    suggestions: _faithChurchOptions,
                    controller: _faithCrunchLevelController,
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return 'Select or write';
                      }
                      return null;
                    },

                  ),
                  _titleWidget('Relational Intentions'),
                  CustomDropDown(
                    selectedOption: _selectedRelationOption,
                    options: _relationOptions,
                    icon: _dropdownArrow(),
                    onChanged: (value) {
                      setState(() {
                        _selectedRelationOption = value;
                      });
                    },
                    validator: (value) => value == null ? 'Select' : null,
                    hintText: Text("Select"),
                  ),
                  _titleWidget('Fashion Style'),
                  CustomDropDown(
                    selectedOption: _selectedFashionOption,
                    options: _fashionOptions,
                    icon: _dropdownArrow(),
                    onChanged: (value) {
                      setState(() {
                        _selectedFashionOption = value;
                      });
                    },
                    validator: (value) => value == null ? 'Select' : null,
                    hintText: Text("Select"),
                  ),

                  _titleWidget('Physical Activity'),
                  CustomDropDown(
                    selectedOption: _selectedPhysicalOption,
                    options: _physicalOptions,
                    icon: _dropdownArrow(),
                    onChanged: (value) {
                      setState(() {
                        _selectedPhysicalOption = value;
                      });
                    },
                    validator: (value) => value == null ? 'Select' : null,
                    hintText: Text("Select"),
                  ),

                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      _titleWidget('Age Preference'),
                      Text(
                        '${ageRange.start.floor()}-${ageRange.end.floor()}',
                        style: TextStyle(
                          color: AppColors.hintText,
                          fontSize: 14.sp,
                        ),
                      ),
                    ],
                  ),
                  RangeSlider(
                    values: ageRange,
                    min: 21,
                    max: 70,
                    divisions: 70 - 21,
                    labels: RangeLabels(
                      '${ageRange.start.round()}',
                      '${ageRange.end.round()}',
                    ),
                    activeColor: AppColors.primary,
                    inactiveColor: Colors.grey.withOpacity(0.3),
                    onChanged: (RangeValues values) =>
                        setState(() => ageRange = values),
                  ),
                  PrimaryButton(
                    text: 'Save & Continue',
                    onTap: () {


                      if (_formKey.currentState!.validate()) {
                        final authProvider = context.read<AuthProvider>();
                        final existingProfileData = authProvider.profileData;

                        final mergedProfileData = ProfileData(
                          // Data from previous screen
                          bio: existingProfileData?.bio,
                          hobbies: existingProfileData?.hobbies,
                          gender: existingProfileData?.gender,
                          age: existingProfileData?.age,
                          country: existingProfileData?.country,
                          location: existingProfileData?.location,
                          educationLevel:  existingProfileData?.educationLevel,
                           ethnicity: existingProfileData?.ethnicity,
                          kids: existingProfileData?.kids,
                          feet: existingProfileData?.feet,
                          futureKids:  existingProfileData?.futureKids,
                          inches: existingProfileData?.inches,
                          latitude:  existingProfileData?.latitude,
                          longitude: existingProfileData?.longitude,
                          placeID: existingProfileData?.placeID,

                          // Data from this screen
                          smokingChoice: _selectedSmokingOption,
                          drinkingChoice: _selectedDrinkingOption,
                          faithLevel: _faithLevelController.text,
                          faithAndChurch: _faithCrunchLevelController.text,
                          relationalIntention: _selectedRelationOption,
                          fashionStyle: _selectedFashionOption,
                          physicalActivity: _selectedPhysicalOption,
                          ageFrom: ageRange.start.toInt(),
                          ageTo: ageRange.end.toInt(),
                        );

                        authProvider.setProfileData(mergedProfileData);

                        context.push(CustomRouts.question);
                      }
                    },
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
