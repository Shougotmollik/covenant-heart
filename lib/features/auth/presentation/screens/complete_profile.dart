import 'dart:convert';

import 'package:christian_dating_app/features/auth/presentation/screens/complete_preference.dart';
import 'package:flutter/services.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/constants/app_colors.dart';
import 'package:christian_dating_app/routes.dart';
import 'package:christian_dating_app/widgets/input_field_v_two.dart';
import 'package:christian_dating_app/widgets/primary_button.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../data/model/country_model.dart';
import '../widgets/country_picker_widgets.dart';

class CompleteProfileScreen extends StatefulWidget {
  const CompleteProfileScreen({super.key});

  @override
  State<CompleteProfileScreen> createState() => _CompleteProfileScreenState();
}

class _CompleteProfileScreenState extends State<CompleteProfileScreen> {



  TextEditingController _aboutController = TextEditingController();
  TextEditingController _hobbiesController = TextEditingController();
  TextEditingController _ageController = TextEditingController();
  TextEditingController _locationController = TextEditingController();
  TextEditingController _heightController = TextEditingController();
  List<CountryModel> allCountries=[];
  String selectedGender = 'Male';
  Future<List<CountryModel>> loadCountries() async {
    final String response = await rootBundle.loadString('assets/country/country.json');
    final List<dynamic> data = json.decode(response);
    return data.map((e) => CountryModel.fromJson(e)).toList();
  }

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) async {
      final countries = await loadCountries();
      setState(() {
        allCountries = countries;
      });
    });
  }

  @override
  void dispose() {
    _aboutController.dispose();
    _hobbiesController.dispose();
    _ageController.dispose();
    _locationController.dispose();
    super.dispose();
  }

  String? _aboutError;
  String? _hobbiesError;
  String? _ageError;
  String? _locationError;
  String? _heightError;
  String? _countryError;

  CountryModel? selectedCountry;

  void _continue() {
    bool hasError = false;

    if (selectedCountry == null) {
      setState(() => _countryError = '* Please select a country');
      Future.delayed(const Duration(seconds: 2), () {
        if (mounted) setState(() => _countryError = null);
      });
      hasError = true;
    }


    if (_aboutController.text.trim().isEmpty) {
      setState(() => _aboutError = '* Please enter about yourself');
      Future.delayed(const Duration(seconds: 2), () {
        if (mounted) setState(() => _aboutError = null);
      });
      hasError = true;
    }

    if (_hobbiesController.text.trim().isEmpty) {
      setState(() => _hobbiesError = '* Please enter your hobbies');
      Future.delayed(const Duration(seconds: 2), () {
        if (mounted) setState(() => _hobbiesError = null);
      });
      hasError = true;
    }

    if (_ageController.text.trim().isEmpty) {
      setState(() => _ageError = '* Please enter your age');
      Future.delayed(const Duration(seconds: 2), () {
        if (mounted) setState(() => _ageError = null);
      });
      hasError = true;
    }

    if (_locationController.text.trim().isEmpty) {
      setState(() => _locationError = '* Please enter your location');
      Future.delayed(const Duration(seconds: 2), () {
        if (mounted) setState(() => _locationError = null);
      });
      hasError = true;
    }

    if (_heightController.text.trim().isEmpty) {
      setState(() => _heightError = '* Please enter your height');
      Future.delayed(const Duration(seconds: 2), () {
        if (mounted) setState(() => _heightError = null);
      });
      hasError = true;
    }

    if (!hasError) {
      context.push(CustomRouts.completePreference);
    }


  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Container(
          width: double.infinity,
          height: double.infinity,
          color: AppColors.surface,
          padding: EdgeInsets.symmetric(horizontal: 20.w),
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              spacing: 10,
              children: [
                Text(
                  'Complete Your Profile',
                  style: TextStyle(
                    color: AppColors.text,
                    fontSize: 26.sp,
                    fontWeight: FontWeight.w700,
                  ),
                ),

                Text(
                  "Country",
                  style: TextStyle(
                    color: AppColors.text,
                    fontSize: 16.sp,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    CountryPickerWidget(
                      allCountries: allCountries,
                      selectedCountry: selectedCountry,
                      onSelected: (value) {
                        setState(() {
                          selectedCountry = value;
                        });
                      },
                    ),
                    if (_countryError != null)
                      Padding(
                        padding: EdgeInsets.only(top: 4.h, left: 12.w),
                        child: Text(
                          _countryError!,
                          style: TextStyle(color: Colors.red, fontSize: 12.sp),
                        ),
                      ),
                  ],
                ),
                Text(
                  "Gender",
                  style: TextStyle(
                    color: AppColors.text,
                    fontSize: 16.sp,
                    fontWeight: FontWeight.w600,
                  ),
                ),

                Row(
                  children: ['Male', 'Female'].map((option) {
                    return Row(
                      children: [
                        Radio<String>(
                          value: option,
                          groupValue: selectedGender,
                          activeColor: AppColors.primary, // circle color
                          onChanged: (value) {
                            setState(() {
                              selectedGender = value!;
                            });
                          },
                        ),
                        Text(option, style: TextStyle(fontSize: 14.sp)),
                      ],
                    );
                  }).toList(),
                ),

                InputFieldVTwo(
                  hintText: 'Write about you...',
                  title: 'About Me',
                  controller: _aboutController,
                  minLines: 4,
                  maxLines: 4,
                  error: _aboutError,
                ),

                InputFieldVTwo(
                  hintText: 'Enter your hobbies...',
                  title: 'Hobbies',
                  controller: _hobbiesController,
                  error: _hobbiesError,
                ),

                InputFieldVTwo(
                  hintText: 'Enter your age',
                  title: 'Age',
                  controller: _ageController,
                  error: _ageError,
                ),

                InputFieldVTwo(
                  hintText: 'Enter your height in cm',
                  title: 'Height',
                  controller: _heightController,
                  error: _heightError,
                ),

                InputFieldVTwo(
                  hintText: 'City, State',
                  title: 'Location',
                  controller: _locationController,
                  error: _locationError,
                ),

                PrimaryButton(
                  text: 'Continue',
                  onTap: () {
                    _continue();

                  },
                ),

              ],
            ),
          ),
        ),
      ),
    );
  }
}
