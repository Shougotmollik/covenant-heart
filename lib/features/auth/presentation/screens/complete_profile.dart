import 'dart:convert';
import 'dart:developer';
import 'package:flutter/services.dart';
import 'package:go_router/go_router.dart';
import 'package:textfield_tags/textfield_tags.dart';
import '../../../../core/constants/app_colors.dart';
import 'package:christian_dating_app/routes.dart';
import 'package:christian_dating_app/widgets/input_field_v_two.dart';
import 'package:christian_dating_app/widgets/primary_button.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';
import '../../../../widgets/custom_dropdown.dart';
import '../../../../widgets/google_map.dart';
import '../../data/model/country_model.dart';
import '../../data/model/complete_profile_model.dart';
import '../widgets/country_picker_widgets.dart';
import '../provider/auth_provider.dart';

class CompleteProfileScreen extends StatefulWidget {
  const CompleteProfileScreen({super.key});

  @override
  State<CompleteProfileScreen> createState() => _CompleteProfileScreenState();
}

class _CompleteProfileScreenState extends State<CompleteProfileScreen> {
  TextEditingController _aboutController = TextEditingController();
  TextEditingController _ageController = TextEditingController();
  TextEditingController _locationController = TextEditingController();
  List<CountryModel> allCountries = [];
  String selectedGender = 'Male';
  String? _kidSelectedValue;
  String? _futureKidSelectedValue;
  String? _feetSelectedValue;
  String? _inchSelectedValue;
  String? _educationLevelSelectedValue;
  String? _ethnicitySelectedValue;
  late PageController _pageController;
  final _hobbiesController = StringTagController();

  Future<List<CountryModel>> loadCountries() async {
    final String response = await rootBundle.loadString(
      'assets/country/country.json',
    );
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
    _pageController.dispose();
    super.dispose();
  }

  String? _aboutError;
  String? _hobbiesError;
  String? _ageError;
  String? _locationError;
  String? _countryError;
  String? _childrenError;
  String? _ethnicityError;
  String? _educationLevelError;
  String? _feetError;
  String? _inchError;
  CountryModel? selectedCountry;

  String? placeID;
  String? longitude;
  String? latitude;

  void _continue() {
    bool hasError = false;

    if (selectedCountry == null) {
      setState(() => _countryError = '* Please select a country');
      Future.delayed(const Duration(seconds: 2), () {
        if (mounted) setState(() => _countryError = null);
      });
      hasError = true;
    }

    if (_kidSelectedValue == null) {
      setState(() => _childrenError = '* Please select children option');
      Future.delayed(const Duration(seconds: 2), () {
        if (mounted) setState(() => _childrenError = null);
      });
      hasError = true;
    }

    if (_ethnicitySelectedValue == null) {
      setState(() => _ethnicityError = '* Please select ethnicity option');
      Future.delayed(const Duration(seconds: 2), () {
        if (mounted) setState(() => _ethnicityError = null);
      });
      hasError = true;
    }

    if (_educationLevelSelectedValue == null) {
      setState(
        () => _educationLevelError = '* Please select education level option',
      );
      Future.delayed(const Duration(seconds: 2), () {
        if (mounted) setState(() => _educationLevelError = null);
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

    if (_hobbiesController.getTags!.isEmpty) {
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

    if (_feetSelectedValue == null) {
      setState(() => _feetError = '* Please select feet');
      Future.delayed(const Duration(seconds: 2), () {
        if (mounted) setState(() => _feetError = null);
      });
      hasError = true;
    }

    if (_inchSelectedValue == null) {
      setState(() => _inchError = '* Please select inch');
      Future.delayed(const Duration(seconds: 2), () {
        if (mounted) setState(() => _inchError = null);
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

    if (!hasError) {
      final profileData = ProfileData(
        bio: _aboutController.text.trim(),
        hobbies: _hobbiesController.getTags!.join(",").toString(),
        gender: selectedGender,
        age: int.tryParse(_ageController.text.trim()),
        country: selectedCountry?.name,
        location: _locationController.text.trim(),
        kids: _kidSelectedValue,
        futureKids: _futureKidSelectedValue,
        ethnicity: _ethnicitySelectedValue,
        educationLevel: _educationLevelSelectedValue,
        feet: _feetSelectedValue,
        inches: _inchSelectedValue,
        placeID: placeID,
        longitude: latitude,
        latitude: longitude,
      );
      context.read<AuthProvider>().setProfileData(profileData);
      context.push(CustomRouts.completePreference);
    }
  }

  Widget _dropdownArrow() {
    return Icon(
      Icons.keyboard_arrow_down_rounded,
      size: 24,
      color: AppColors.border,
    );
  }

  List<String> hobbySuggestions = [
    "Acting",
    "Archery",
    "Anime",
    "Astronomy",
    "Astrology",
    "Baking",
    "Beading",
    "Birdwatching",
    "Boardgames",
    "Blogging",
    "Bodybuilding",
    "Bowling",
    "Boxing",
    "Camping",
    "Cards",
    "Carving",
    "Chess",
    "Coding",
    "Comics",
    "Collecting",
    "Coins",
    "Cooking",
    "Crossfit",
    "Cycling",
    "Dancing",
    "DJing",
    "Drawing",
    "Drumming",
    "Editing",
    "Electronics",
    "Exploring",
    "Fashion",
    "Filmmaking",
    "Fitness",
    "Fishing",
    "Gaming",
    "Gardening",
    "Guitar",
    "Glassblowing",
    "Hiking",
    "Hunting",
    "Journaling",
    "Judo",
    "Karate",
    "Knitting",
    "Languages",
    "Makeup",
    "Meditation",
    "Models",
    "Manga",
    "Music",
    "Novels",
    "Origami",
    "Painting",
    "Pilates",
    "Photography",
    "Poetry",
    "Podcasting",
    "Pottery",
    "Puzzles",
    "Reading",
    "Robotics",
    "Running",
    "Saxophone",
    "Scrapbook",
    "Sculpting",
    "Sewing",
    "Shopping",
    "Sketching",
    "Skating",
    "Skincare",
    "Skiing",
    "Snowboarding",
    "Stories",
    "Surfing",
    "Taekwondo",
    "Tattooing",
    "Traveling",
    "Trumpet",
    "Ukulele",
    "Vlogging",
    "Violin",
    "Volunteering",
    "Weightlifting",
    "Woodworking",
    "Writing",
    "Yoga",
  ];

  @override
  Widget build(BuildContext context) {
    final _distanceToField = MediaQuery.sizeOf(context).width;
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
                Text(
                  "Do you have children?",
                  style: TextStyle(
                    color: AppColors.text,
                    fontSize: 16.sp,
                    fontWeight: FontWeight.w600,
                  ),
                ),

                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    CustomDropDown(
                      selectedOption: _kidSelectedValue,
                      options: ["Don't have kids", "Have kids"],
                      icon: _dropdownArrow(),
                      onChanged: (value) {
                        setState(() {
                          _kidSelectedValue = value;
                        });
                      },
                      validator: (value) => value == null ? 'Select' : null,
                      hintText: Text("Select"),
                    ),

                    if (_childrenError != null)
                      Padding(
                        padding: EdgeInsets.only(top: 4.h, left: 12.w),
                        child: Text(
                          _childrenError!,
                          style: TextStyle(color: Colors.red, fontSize: 12.sp),
                        ),
                      ),
                  ],
                ),
                Text(
                  "Future Children Plans",
                  style: TextStyle(
                    color: AppColors.text,
                    fontSize: 16.sp,
                    fontWeight: FontWeight.w600,
                  ),
                ),

                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    CustomDropDown(
                      selectedOption: _futureKidSelectedValue,
                      options: [
                        "Open to kids",
                        "Want kids",
                        "Want more kids",
                        "Don't want more kids",
                        "Don't want kids",
                        "Unsure",
                      ],
                      icon: _dropdownArrow(),
                      onChanged: (value) {
                        setState(() {
                          _futureKidSelectedValue = value;
                        });
                      },
                      validator: (value) => value == null ? 'Select' : null,
                      hintText: Text("Select"),
                    ),

                    if (_childrenError != null)
                      Padding(
                        padding: EdgeInsets.only(top: 4.h, left: 12.w),
                        child: Text(
                          _childrenError!,
                          style: TextStyle(color: Colors.red, fontSize: 12.sp),
                        ),
                      ),
                  ],
                ),

                Text(
                  "Ethnicity",
                  style: TextStyle(
                    color: AppColors.text,
                    fontSize: 16.sp,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    CustomDropDown(
                      selectedOption: _ethnicitySelectedValue,
                      options: [
                        "Caucasian",
                        "African American",
                        "Chinese",
                        "Caribbean",
                        "Middle Eastern",
                        "Asian",
                        "Jewish",
                        "Hispanic",
                        "Native American",
                        "Black American",
                        "African",
                        "Haitian",
                        "Armenian",
                        "Dominican",
                      ],
                      icon: _dropdownArrow(),
                      onChanged: (value) {
                        setState(() {
                          _ethnicitySelectedValue = value;
                        });
                      },
                      validator: (value) => value == null ? 'Select' : null,
                      hintText: Text("Select"),
                    ),

                    if (_ethnicityError != null)
                      Padding(
                        padding: EdgeInsets.only(top: 4.h, left: 12.w),
                        child: Text(
                          _ethnicityError!,
                          style: TextStyle(color: Colors.red, fontSize: 12.sp),
                        ),
                      ),
                  ],
                ),

                Text(
                  "Hobbies",
                  style: TextStyle(
                    color: AppColors.text,
                    fontSize: 16.sp,
                    fontWeight: FontWeight.w600,
                  ),
                ),

                Autocomplete<String>(
                  optionsViewBuilder: (context, onSelected, options) {
                    return Container(
                      margin: const EdgeInsets.symmetric(vertical: 4.0),
                      child: Align(
                        alignment: Alignment.topCenter,
                        child: Material(
                          color: AppColors.surface,
                          elevation: 4.0,
                          child: ConstrainedBox(
                            constraints: const BoxConstraints(maxHeight: 200),
                            child: ListView.builder(
                              shrinkWrap: true,
                              itemCount: options.length,
                              itemBuilder: (BuildContext context, int index) {
                                final String option = options.elementAt(index);

                                return ListTile(
                                  onTap: () {
                                    onSelected(option);
                                  },
                                  title: Text(
                                    option,
                                    textAlign: TextAlign.left,
                                    style: const TextStyle(color: Colors.black),
                                  ),
                                );
                              },
                            ),
                          ),
                        ),
                      ),
                    );
                  },
                  optionsBuilder: (TextEditingValue textEditingValue) {
                    if (textEditingValue.text == '') {
                      return const Iterable<String>.empty();
                    }
                    return hobbySuggestions.where(
                      (option) => option.toLowerCase().contains(
                        textEditingValue.text.toLowerCase(),
                      ),
                    );
                  },
                  onSelected: (String selectedTag) {
                    _hobbiesController.onTagSubmitted(selectedTag);
                  },
                  fieldViewBuilder:
                      (
                        context,
                        textEditingController,
                        focusNode,
                        onFieldSubmitted,
                      ) {
                        return TextFieldTags<String>(
                          textEditingController: textEditingController,
                          focusNode: focusNode,
                          textfieldTagsController: _hobbiesController,
                          textSeparators: const [' ', ','],
                          letterCase: LetterCase.normal,
                          validator: (String tag) {
                            if (tag.isEmpty) {
                              return "Hobby can't be empty";
                            }
                            return null;
                          },
                          inputFieldBuilder: (context, inputFieldValues) {
                            return TextField(
                              controller:
                                  inputFieldValues.textEditingController,
                              focusNode: inputFieldValues.focusNode,
                              decoration: InputDecoration(
                                isDense: true,
                                border: const OutlineInputBorder(
                                  borderSide: BorderSide(
                                    color: AppColors.border,
                                  ),
                                ),
                                focusedBorder: const OutlineInputBorder(
                                  borderSide: BorderSide(
                                    color: AppColors.border,
                                  ),
                                ),
                                errorBorder: const OutlineInputBorder(
                                  borderSide: BorderSide(color: Colors.red),
                                ),
                                hintText: inputFieldValues.tags.isNotEmpty
                                    ? ''
                                    : "Enter hobby...",
                                hintStyle: TextStyle(color: AppColors.hintText),
                                errorText:
                                    _hobbiesError ?? inputFieldValues.error,
                                prefixIconConstraints: BoxConstraints(
                                  maxWidth: _distanceToField * 0.75,
                                ),
                                prefixIcon: inputFieldValues.tags.isNotEmpty
                                    ? SingleChildScrollView(
                                        controller: inputFieldValues
                                            .tagScrollController,
                                        scrollDirection: Axis.horizontal,
                                        child: Row(
                                          children: inputFieldValues.tags.map((
                                            String tag,
                                          ) {
                                            return Container(
                                              decoration: const BoxDecoration(
                                                borderRadius: BorderRadius.all(
                                                  Radius.circular(10.0),
                                                ),
                                                color: Color(0xFFCE8B38),
                                              ),
                                              margin: const EdgeInsets.only(
                                                right: 5.0,
                                                left: 5,
                                              ),
                                              padding:
                                                  const EdgeInsets.symmetric(
                                                    horizontal: 10.0,
                                                    vertical: 4.0,
                                                  ),
                                              child: Row(
                                                mainAxisAlignment:
                                                    MainAxisAlignment
                                                        .spaceBetween,
                                                children: [
                                                  InkWell(
                                                    child: Text(
                                                      tag,
                                                      style: const TextStyle(
                                                        color: Colors.white,
                                                      ),
                                                    ),
                                                  ),
                                                  const SizedBox(width: 4.0),
                                                  InkWell(
                                                    child: const Icon(
                                                      Icons.cancel,
                                                      size: 14.0,
                                                      color: Color.fromARGB(
                                                        255,
                                                        233,
                                                        233,
                                                        233,
                                                      ),
                                                    ),
                                                    onTap: () {
                                                      inputFieldValues
                                                          .onTagRemoved(tag);
                                                    },
                                                  ),
                                                ],
                                              ),
                                            );
                                          }).toList(),
                                        ),
                                      )
                                    : null,
                              ),
                              onChanged: inputFieldValues.onTagChanged,
                              onSubmitted: inputFieldValues.onTagSubmitted,
                            );
                          },
                        );
                      },
                ),
                Text(
                  "Education Level",
                  style: TextStyle(
                    color: AppColors.text,
                    fontSize: 16.sp,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    CustomDropDown(
                      selectedOption: _educationLevelSelectedValue,
                      options: [
                        "High school",
                        "Trade/tech school",
                        "In college",
                        "Undergraduate",
                        "Graduate Degree",
                      ],
                      icon: _dropdownArrow(),
                      onChanged: (value) {
                        setState(() {
                          _educationLevelSelectedValue = value;
                        });
                      },
                      validator: (value) => value == null ? 'Select' : null,
                      hintText: Text("Select"),
                    ),

                    if (_educationLevelError != null)
                      Padding(
                        padding: EdgeInsets.only(top: 4.h, left: 12.w),
                        child: Text(
                          _educationLevelError!,
                          style: TextStyle(color: Colors.red, fontSize: 12.sp),
                        ),
                      ),
                  ],
                ),

                InputFieldVTwo(
                  hintText: 'Enter your age',
                  title: 'Age',
                  controller: _ageController,
                  error: _ageError,
                ),
                Text(
                  "Height",
                  style: TextStyle(
                    color: AppColors.text,
                    fontSize: 16.sp,
                    fontWeight: FontWeight.w600,
                  ),
                ),

                Row(
                  spacing: 10,
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          CustomDropDown(
                            selectedOption: _feetSelectedValue,
                            options: ["1", "2", "3", "4", "5", "6", "7"],
                            icon: _dropdownArrow(),
                            onChanged: (value) {
                              setState(() {
                                _feetSelectedValue = value;
                              });
                            },
                            validator: (value) =>
                                value == null ? 'Select' : null,
                            hintText: Text("Feet"),
                          ),
                          if (_feetError != null)
                            Padding(
                              padding: EdgeInsets.only(top: 4.h, left: 12.w),
                              child: Text(
                                _feetError!,
                                style: TextStyle(
                                  color: Colors.red,
                                  fontSize: 12.sp,
                                ),
                              ),
                            ),
                        ],
                      ),
                    ),

                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          CustomDropDown(
                            selectedOption: _inchSelectedValue,
                            options: [
                              "0",
                              "1",
                              "2",
                              "3",
                              "4",
                              "5",
                              "6",
                              "7",
                              "8",
                              "9",
                              "10",
                              "11",
                            ],
                            icon: _dropdownArrow(),
                            onChanged: (value) {
                              setState(() {
                                _inchSelectedValue = value;
                              });
                            },
                            validator: (value) =>
                                value == null ? 'Select' : null,
                            hintText: Text("Inch"),
                          ),
                          if (_inchError != null)
                            Padding(
                              padding: EdgeInsets.only(top: 4.h, left: 12.w),
                              child: Text(
                                _inchError!,
                                style: TextStyle(
                                  color: Colors.red,
                                  fontSize: 12.sp,
                                ),
                              ),
                            ),
                        ],
                      ),
                    ),
                  ],
                ),

                // Column(
                //   mainAxisAlignment: MainAxisAlignment.center,
                //   crossAxisAlignment: CrossAxisAlignment.center,
                //   children: [
                //     Container(
                //       height: 50,
                //       width: MediaQuery.sizeOf(context).width,
                //       decoration: BoxDecoration(
                //         borderRadius: BorderRadius.circular(10),
                //         border: Border.all(color: AppColors.border),
                //       ),
                //       child: PageView.builder(
                //           controller: _pageController,
                //           scrollDirection: Axis.horizontal,
                //         itemCount:  300,
                //         onPageChanged: (value) {
                //           setState(() {
                //             heightSelectedValue = value;
                //           });
                //         },
                //         itemBuilder: (context, index) {
                //           return Center(
                //             child: Text(
                //                 index.toString(),
                //               style:heightSelectedValue== index?
                //               TextStyle(
                //                 color: Colors.black,
                //                 fontSize: 16.sp,
                //                 fontWeight: FontWeight.w600,
                //               )
                //                   :
                //               TextStyle(
                //                 color: Colors.grey,
                //                 fontSize: 12.sp,
                //                 fontWeight: FontWeight.normal,
                //               )
                //             ),
                //           );
                //         },
                //       ),
                //     ),
                //     Icon(
                //       Icons.arrow_drop_up,
                //       size: 32,
                //     ),
                //   ],
                // ),
                InputFieldVTwo(
                  hintText: 'City, State',
                  title: 'Location',
                  controller: _locationController,
                  error: _locationError,
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => GoogleMapScreen(
                          apiKey: "AIzaSyC8DeqOM4oFzpQUckSYy6OLBJpWC3ihlqE",
                          withScaffold: true,
                          onLocationSelect: (value) {
                            setState(() {
                              _locationController.text = value.name;
                              placeID = value.placeId;
                              latitude = value.position.latitude.toString();
                              longitude = value.position.longitude.toString();
                            });
                            Navigator.pop(context);
                          },
                        ),
                      ),
                    );
                  },
                ),

                SizedBox(height: 20.h),
                PrimaryButton(
                  text: 'Continue',
                  onTap: () {
                    _continue();
                  },
                ),
                SizedBox(height: 20.h),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
