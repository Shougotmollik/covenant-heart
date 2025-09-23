import '../../../core/constants/app_colors.dart';
import 'package:christian_dating_app/routes.dart';
import 'package:christian_dating_app/widgets/custom_dropdown.dart';
import 'package:christian_dating_app/widgets/input_field_v_two.dart';
import 'package:christian_dating_app/widgets/primary_app_bar.dart';
import 'package:christian_dating_app/widgets/primary_button.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class EditProfileScreen extends StatefulWidget {
  const EditProfileScreen({super.key});

  @override
  State<EditProfileScreen> createState() => _EditProfileScreenState();
}

class _EditProfileScreenState extends State<EditProfileScreen> {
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
  List<String> _smokingOptions = [
    'Select',
    'Never',
    'Occasionally',
    'Regularly',
  ];

  String _selectedDrinkingOption = 'Select';
  List<String> _drinkingOptions = [
    'Select',
    'Never',
    'Occasionally',
    'Regularly',
  ];

  String _selectedPhysicalOption = 'Select';
  List<String> _physicalOptions = [
    'Select',
    'Never',
    'Occasionally',
    'Regularly',
  ];

  String _selectedFashionOption = 'Select';
  List<String> _fashionOptions = [
    'Select',
    'Casual',
    'Formal',
    'Trendy',
    'Classic',
  ];

  String _selectedFaithLevelOption = 'Select';
  List<String> _faithLevelOptions = [
    'Select',
    'Very Strong',
    'Strong',
    'Moderate',
    'Exploring',
  ];

  String _selectedRelationOption = 'Select';
  List<String> _relationOptions = [
    'Select',
    'Long-term dating',
    'Marriage',
    'Friendship',
    'Still exploring',
  ];

  String _selectedFaithChurchOption = 'Select';
  List<String> _faithChurchOptions = [
    'Select',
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
      // body: Container(
      //   width: double.infinity,
      //   height: double.infinity,
      //   color: AppColors.surface,
      //   padding: EdgeInsets.symmetric(horizontal: 20.w),
      //   child: SingleChildScrollView(
      //     child: Column(
      //       crossAxisAlignment: CrossAxisAlignment.start,
      //       children: [
      //         SafeArea(child: PrimaryAppBar(title: 'Edit Your Profile')),
      //         InputFieldVTwo(
      //           hintText: 'Enter your name...',
      //           title: 'Full Name',
      //           controller: _nameController,
      //         ),
      //         SizedBox(height: 24.h),
      //         InputFieldVTwo(
      //           hintText: 'Write about you...',
      //           title: 'About Me',
      //           controller: _aboutController,
      //           minLines: 4,
      //           maxLines: 4,
      //         ),
      //         SizedBox(height: 24.h),
      //         InputFieldVTwo(
      //           hintText: 'Enter your name...',
      //           title: 'Hobbies',
      //           controller: _nameController,
      //         ),
      //         SizedBox(height: 24.h),
      //         InputFieldVTwo(
      //           hintText: 'Enter your age',
      //           title: 'Age',
      //           controller: _nameController,
      //         ),
      //         SizedBox(height: 24.h),
      //         _titleWidget('Country'),
      //         CustomDropDown(
      //           selectedOption: 'Select Country',
      //           options: ['Select Country', 'America', 'Bangladesh', 'England'],
      //         ),
      //         SizedBox(height: 24.h),
      //         InputFieldVTwo(
      //           hintText: 'City, State',
      //           title: 'Location',
      //           controller: _nameController,
      //         ),
      //         SizedBox(height: 36.h),
      //         Text(
      //           'Lifestyle Preferences',
      //           style: TextStyle(
      //             color: AppColors.text,
      //             fontSize: 26.sp,
      //             fontWeight: FontWeight.w700,
      //           ),
      //         ),
      //         SizedBox(height: 24.h),
      //         Row(
      //           children: [
      //             Expanded(
      //               child: Container(
      //                 width: double.infinity,
      //                 child: Column(
      //                   crossAxisAlignment: CrossAxisAlignment.start,
      //                   children: [
      //                     _titleWidget('Smoking'),
      //                     CustomDropDown(
      //                       selectedOption: _selectedSmokingOption,
      //                       options: _smokingOptions,
      //                       icon: _dropdownArrow(),
      //                       onChanged: (value) {
      //                         setState(() {
      //                           _selectedSmokingOption = value;
      //                         });
      //                       },
      //                     ),
      //                   ],
      //                 ),
      //               ),
      //             ),
      //             SizedBox(width: 12.w),
      //             Expanded(
      //               child: Container(
      //                 width: double.infinity,
      //                 child: Column(
      //                   crossAxisAlignment: CrossAxisAlignment.start,
      //                   children: [
      //                     _titleWidget('Drinking'),
      //                     CustomDropDown(
      //                       selectedOption: _selectedDrinkingOption,
      //                       options: _drinkingOptions,
      //                       icon: _dropdownArrow(),
      //                       onChanged: (value) {
      //                         setState(() {
      //                           _selectedDrinkingOption = value;
      //                         });
      //                       },
      //                     ),
      //                   ],
      //                 ),
      //               ),
      //             ),
      //           ],
      //         ),
      //         SizedBox(height: 24.h),
      //         _titleWidget('Faith Level'),
      //         CustomDropDown(
      //           selectedOption: _selectedFaithLevelOption,
      //           options: _faithLevelOptions,
      //           icon: _dropdownArrow(),
      //           onChanged: (value) {
      //             setState(() {
      //               _selectedFaithLevelOption = value;
      //             });
      //           },
      //         ),
      //         SizedBox(height: 24.h),
      //         _titleWidget('Faith & Church'),
      //         CustomDropDown(
      //           selectedOption: _selectedFaithChurchOption,
      //           options: _faithChurchOptions,
      //           icon: _dropdownArrow(),
      //           onChanged: (value) {
      //             setState(() {
      //               _selectedFaithChurchOption = value;
      //             });
      //           },
      //         ),
      //         SizedBox(height: 24.h),
      //         _titleWidget('Relational Intentions'),
      //         CustomDropDown(
      //           selectedOption: _selectedRelationOption,
      //           options: _relationOptions,
      //           icon: _dropdownArrow(),
      //           onChanged: (value) {
      //             setState(() {
      //               _selectedRelationOption = value;
      //             });
      //           },
      //         ),
      //         SizedBox(height: 24.h),
      //         _titleWidget('Fashion Style'),
      //         CustomDropDown(
      //           selectedOption: _selectedFashionOption,
      //           options: _fashionOptions,
      //           icon: _dropdownArrow(),
      //           onChanged: (value) {
      //             setState(() {
      //               _selectedFashionOption = value;
      //             });
      //           },
      //         ),
      //         SizedBox(height: 24.h),
      //         _titleWidget('Physical Activity'),
      //         CustomDropDown(
      //           selectedOption: _selectedPhysicalOption,
      //           options: _physicalOptions,
      //           icon: _dropdownArrow(),
      //           onChanged: (value) {
      //             setState(() {
      //               _selectedPhysicalOption = value;
      //             });
      //           },
      //         ),
      //         SizedBox(height: 24.h),
      //         Row(
      //           mainAxisAlignment: MainAxisAlignment.spaceBetween,
      //           children: [
      //             _titleWidget('Age Preference'),
      //             Text(
      //               '${ageRange.start.floor()}-${ageRange.end.floor()}',
      //               style: TextStyle(
      //                 color: AppColors.hintText,
      //                 fontSize: 14.sp,
      //               ),
      //             ),
      //           ],
      //         ),
      //         RangeSlider(
      //           values: ageRange,
      //           min: 21,
      //           max: 68,
      //           divisions: 68 - 21,
      //           labels: RangeLabels(
      //             '${ageRange.start.round()}',
      //             '${ageRange.end.round()}',
      //           ),
      //           activeColor: AppColors.primary,
      //           inactiveColor: Colors.grey.withOpacity(0.3),
      //           onChanged: (RangeValues values) =>
      //               setState(() => ageRange = values),
      //         ),
      //         SizedBox(height: 72.h),
      //         PrimaryButton(
      //           text: 'Save Profile & Continue',
      //           onTap: () {
      //             myRoutes.pop();
      //           },
      //         ),
      //         SizedBox(height: 72.h),
      //       ],
      //     ),
      //   ),
      // ),
    );
  }
}
