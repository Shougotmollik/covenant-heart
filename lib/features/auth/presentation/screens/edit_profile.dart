import 'dart:convert';
import 'dart:developer';
import 'package:christian_dating_app/features/auth/data/model/user_model.dart';
import 'package:christian_dating_app/features/auth/presentation/provider/auth_provider.dart';
import 'package:christian_dating_app/widgets/primary_button.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';
import 'package:textfield_tags/textfield_tags.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../widgets/custom_dropdown.dart';
import '../../../../widgets/google_map.dart';
import '../../../../widgets/input_field_v_two.dart';
import '../../data/model/country_model.dart';
import '../../data/model/use_model_dto.dart';
import '../widgets/country_picker_widgets.dart';
import '../widgets/suggestion_text_formfield.dart';

class EditProfileScreen extends StatefulWidget {
  const EditProfileScreen({super.key});

  @override
  State<EditProfileScreen> createState() => _EditProfileScreenState();
}

class _EditProfileScreenState extends State<EditProfileScreen> {
  TextEditingController _nameController = TextEditingController();
  TextEditingController _aboutController = TextEditingController();
  TextEditingController _namesController = TextEditingController();

  TextEditingController _ageController = TextEditingController();
  TextEditingController _locationController = TextEditingController();

  @override
  void dispose() {
    _nameController.dispose();
    _aboutController.dispose();
    _hobbiesController.dispose();
    _ageController.dispose();
    _locationController.dispose();
    _nameController.dispose();
    super.dispose();
  }

  List<CountryModel> allCountries = [];
  CountryModel? selectedCountry;
  String? aboutError;
  String? _hobbiesError;
  String? _ageError;
  String? _locationError;
  String? nameError;

  String? selectedGender;
  String? selectKid;
  String? futureKid;
  String? ethnicitySelectedValue;
  final _hobbiesController = StringTagController();
  String? _educationLevelSelectedValue;
  String? _feetSelectedValue;
  String? _inchSelectedValue;
  String? _selectedSmokingOption;
  String? _selectedRelationOption;
  String? _selectedFashionOption;
  String? _selectedPhysicalOption;
  String? _selectedDrinkingOption;

  List<String> _smokingOptions = [ 'Regularly', 'Occasionally','Rarely','Never',];
  List<String> _drinkingOptions =  [ 'Regularly', 'Occasionally','Rarely','Never',];
  List<String> _physicalOptions = ['Frequently Active','Somewhat Active',"Rarely Active" ,'Inactive'];
  List<String> _fashionOptions = ['Casual', 'Formal', 'Trendy', 'Classic'];
  List<String> _faithChurchOptions = [
    'Christian',
    'Baptist',
    'Evangelical',
    'Lutheran',
    'Methodist',
    'Church Of God Seventh Day',
    'Seventh Day Adventist',
  ];
  List<String> _relationOptions = [
    'Long-Term Dating',
    'Marriage',
    'Friendship',
    'Still Exploring',
  ];
  Future<List<CountryModel>> loadCountries() async {
    final String response = await rootBundle.loadString(
      'assets/country/country.json',
    );
    final List<dynamic> data = json.decode(response);
    return data.map((e) => CountryModel.fromJson(e)).toList();
  }
  RangeValues ageRange = const RangeValues(21, 70);
  TextEditingController _faithLevelController = TextEditingController();
  TextEditingController _faithCrunchLevelController = TextEditingController();


  String? placeID;
  String? longitude;
  String? latitude;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) async {
      await loadCountries().then((value) {
        setState(() {
          allCountries = value;
        });
        final authProvider = Provider.of<AuthProvider>(context, listen: false);
        final matchedCountry = allCountries.firstWhere((c) => c.name == authProvider.userModel!.profile.country,);
        selectedCountry = CountryModel(
          code: matchedCountry.code,
          name: authProvider.userModel!.profile.country,
        );
        selectedGender = authProvider.userModel!.profile.gender;
        selectKid = authProvider.userModel!.profile.kids;
        ethnicitySelectedValue = authProvider.userModel!.profile.ethnitity;
        _aboutController.text = authProvider.userModel!.profile.bio;
        _educationLevelSelectedValue = authProvider.userModel!.profile.educationLevel;
        _ageController.text = authProvider.userModel!.profile.age.toString();
        _feetSelectedValue = authProvider.userModel!.profile.feet.toString();
        _inchSelectedValue = authProvider.userModel!.profile.inch.toString();
        _selectedSmokingOption = authProvider.userModel!.profile.smokingChoice;
        _selectedDrinkingOption = authProvider.userModel!.profile.drinkingChoice;
        _faithLevelController.text = authProvider.userModel!.profile.faithLevel;
        _faithCrunchLevelController.text = authProvider.userModel!.profile.faithAndChurch;
        _selectedRelationOption = authProvider.userModel!.profile.relationalIntention;
        _selectedFashionOption = authProvider.userModel!.profile.fashionStyle;
        futureKid = authProvider.userModel!.profile.futureKids;
        _selectedPhysicalOption = authProvider.userModel!.profile.physicalActivity;
        ageRange = RangeValues(
          (authProvider.userModel!.profile.ageFrom).toDouble(),
          (authProvider.userModel!.profile.ageTo ).toDouble(),
        );
        _locationController .text = authProvider.userModel!.profile.location;
        placeID = authProvider.userModel!.profile.placeId;
        latitude = authProvider.userModel!.profile.latitude.toString();
        longitude = authProvider.userModel!.profile.longitude.toString();
        _nameController .text = authProvider.userModel!.fullName;

      });
    });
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
  List<String> _faithLevelOptions = [
    'Very Strong',
    'Strong',
    'Moderate',
    'Minimal',
    'Exploring',
  ];

  Future validateAndSubmit()async {


    if (_aboutController.text.isEmpty) {
      setState(() {
        aboutError = "This field is required";
      });
    }

     else if(_nameController.text.isEmpty ){
      setState(() => nameError = '* Please enter your name');
      Future.delayed(const Duration(seconds: 2), () {
        if (mounted) setState(() => nameError = null);
      });
    }
    else if (_hobbiesController.getTags!.isEmpty) {
      setState(() => _hobbiesError = '* Please enter your hobbies');
      Future.delayed(const Duration(seconds: 2), () {
        if (mounted) setState(() => _hobbiesError = null);
      });
    }
    else if (_ageController.text.isEmpty) {
      setState(() {
        _ageError = "This field is required";
      });
      Future.delayed(const Duration(seconds: 2), () {
        if (mounted) setState(() => _ageError = null);
      });
    }
    else if (_locationController.text.isEmpty) {
      setState(() {
        _locationError = "This field is required";
      });
      Future.delayed(const Duration(seconds: 2), () {
        if (mounted) setState(() => _locationError = null);
      });
    }
    else{

      UserProfileDto  userModelDto = UserProfileDto(
        country:  selectedCountry!.name,
        gender:  selectedGender,
        kids:  selectKid,
        bio:  _aboutController.text,
        ethnicity:  ethnicitySelectedValue,
        hobbies:  _hobbiesController.getTags!.join(','),
        educationLevel:  _educationLevelSelectedValue,
        age:  int.parse(_ageController.text),
        feet:  int.parse(_feetSelectedValue!),
        inch:  int.parse(_inchSelectedValue!),
        location:  _locationController.text,
        smokingChoice:  _selectedSmokingOption,
        drinkingChoice:  _selectedDrinkingOption,
        faithLevel:  _faithLevelController.text,
        faithAndChurch:  _faithCrunchLevelController.text,
        relationalIntention:  _selectedRelationOption,
        fashionStyle:  _selectedFashionOption,
        physicalActivity:  _selectedPhysicalOption,
        ageFrom:  ageRange.start.floor(),
        ageTo:  ageRange.end.floor(),
        placeId: placeID,
        latitude: latitude,
        longitude: longitude,
        name: _nameController.text,
        futureKids:  futureKid,
      );

      final authProvider = Provider.of<AuthProvider>(context, listen: false);

     await authProvider.updateUserProfile(userModelDto).then((_) {
        if (authProvider.updateProfileSuccessMessage.isNotEmpty) {
          ScaffoldMessenger.of(context).showSnackBar(
             SnackBar(
              content: Text(authProvider.updateProfileSuccessMessage),
            ),
          );
          // Navigator.pop(context);
        } else {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text(authProvider.updateProfileErrorMessage),
            ),
          );
        }
      });



    }


  }
  Widget _titleWidget(String text) {
    return Padding(
      padding: EdgeInsets.only(bottom: 4.h),
      child: Text(
        text,
        style: TextStyle(
          color: AppColors.text,
          fontWeight: FontWeight.w600,
          fontSize: 16.sp,
        ),
      ),
    );
  }



  @override
  Widget build(BuildContext context) {
    final _distanceToField = MediaQuery.sizeOf(context).width;
    final authProvider = context.watch<AuthProvider>();
    return Scaffold(
      backgroundColor: AppColors.surface,
      appBar: AppBar(
        title: Text("Edit Profile"),
        backgroundColor: AppColors.surface,
      ),
      body: SafeArea(

        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 15.0),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.start,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                InputFieldVTwo(
                  hintText: 'Enter your Name',
                  title: 'Name',
                  controller: _nameController,
                  error: nameError,
                ),

                SizedBox(height: 10.h),
                Text(
                  "Country",
                  style: TextStyle(
                    color: AppColors.text,
                    fontSize: 16.sp,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                CountryPickerWidget(
                  allCountries: allCountries,
                  selectedCountry: selectedCountry,
                  onSelected: (value) {
                    setState(() {
                      selectedCountry = value;
                    });
                  },
                ),
                SizedBox(height: 10.h),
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
                SizedBox(height: 10.h),
                Text(
                  "Do you want children?",
                  style: TextStyle(
                    color: AppColors.text,
                    fontSize: 16.sp,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                CustomDropDown(
                  selectedOption: selectKid,
                  options: [
                    "Don't have kids",
                    "Have kids",
                  ],
                  icon: Icon(
                    Icons.keyboard_arrow_down_rounded,
                    size: 24,
                    color: AppColors.border,
                  ),
                  onChanged: (value) {
                    setState(() {
                      selectKid = value;
                    });
                  },
                  validator: (value) => value == null ? 'Select' : null,
                  hintText: Text("Select"),
                ),
                SizedBox(height: 10.h),

                Text(
                  "Future children plan",
                  style: TextStyle(
                    color: AppColors.text,
                    fontSize: 16.sp,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                CustomDropDown(
                  selectedOption: futureKid,
                  options: ["Open to kids","Want more kids", "Don't want more kids","Don't want kids","Unsure",],
                  icon: Icon(
                    Icons.keyboard_arrow_down_rounded,
                    size: 24,
                    color: AppColors.border,
                  ),
                  onChanged: (value) {
                    setState(() {
                      futureKid = value;
                    });
                  },
                  validator: (value) => value == null ? 'Select' : null,
                  hintText: Text("Select"),
                ),
                SizedBox(height: 10.h),
                Text(
                  "Ethnicity",
                  style: TextStyle(
                    color: AppColors.text,
                    fontSize: 16.sp,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                CustomDropDown(
                  selectedOption: ethnicitySelectedValue,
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
                  icon: Icon(
                    Icons.keyboard_arrow_down_rounded,
                    size: 24,
                    color: AppColors.border,
                  ),
                  onChanged: (value) {
                    setState(() {
                      ethnicitySelectedValue = value;
                    });
                  },
                  validator: (value) => value == null ? 'Select' : null,
                  hintText: Text("Select"),
                ),
                SizedBox(height: 10.h),
                InputFieldVTwo(
                  hintText: 'Write about you...',
                  title: 'About Me',
                  controller: _aboutController,
                  minLines: 4,
                  maxLines: 4,
                  error: aboutError,
                ),
                SizedBox(height: 10.h),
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
                          initialTags: authProvider.userModel!.profile.hobbies,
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
                              controller: inputFieldValues.textEditingController,
                              focusNode: inputFieldValues.focusNode,
                              decoration: InputDecoration(
                                isDense: true,
                                border: const OutlineInputBorder(
                                  borderSide: BorderSide(color: AppColors.border),
                                ),
                                focusedBorder: const OutlineInputBorder(
                                  borderSide: BorderSide(color: AppColors.border),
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
                                        controller:
                                            inputFieldValues.tagScrollController,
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
                                              padding: const EdgeInsets.symmetric(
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
                SizedBox(height: 10.h),
                Text(
                  "Education Level",
                  style: TextStyle(
                    color: AppColors.text,
                    fontSize: 16.sp,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                CustomDropDown(
                  selectedOption: _educationLevelSelectedValue,
                  options: [
                    "High school",
                    "Trade/tech school",
                    "In college",
                    "Undergraduate",
                    "Graduate Degree",
                  ],
                  icon: Icon(
                    Icons.keyboard_arrow_down_rounded,
                    size: 24,
                    color: AppColors.border,
                  ),
                  onChanged: (value) {
                    setState(() {
                      _educationLevelSelectedValue = value;
                    });
                  },
                  validator: (value) => value == null ? 'Select' : null,
                  hintText: Text("Select"),
                ),
                SizedBox(height: 10.h),
                InputFieldVTwo(
                  hintText: 'Enter your age',
                  title: 'Age',
                  controller: _ageController,
                  error: _ageError,
                ),
                SizedBox(height: 10.h),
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
                      child:  CustomDropDown(
                        selectedOption: _feetSelectedValue,
                        options: ["1", "2", "3", "4", "5", "6", "7"],
                        icon: Icon(
                          Icons.keyboard_arrow_down_rounded,
                          size: 24,
                          color: AppColors.border,
                        ),
                        onChanged: (value) {
                          setState(() {
                            _feetSelectedValue = value;
                          });
                        },
                        validator: (value) => value == null ? 'Select' : null,
                        hintText: Text("Feet"),
                      ),
                    ),
        
                    Expanded(
                      child: CustomDropDown(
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
                        icon: Icon(
                          Icons.keyboard_arrow_down_rounded,
                          size: 24,
                          color: AppColors.border,
                        ),
                        onChanged: (value) {
                          setState(() {
                            _inchSelectedValue = value;
                          });
                        },
                        validator: (value) => value == null ? 'Select' : null,
                        hintText: Text("Inch"),
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 10.h),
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
                              icon: Icon(
                                Icons.keyboard_arrow_down_rounded,
                                size: 24,
                                color: AppColors.border,
                              ),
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
                              icon: Icon(
                                Icons.keyboard_arrow_down_rounded,
                                size: 24,
                                color: AppColors.border,
                              ),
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
                SizedBox(height: 10.h),
                Row(
                  spacing: 10,
                  children: [
                  Expanded(child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      _titleWidget('Faith & Church'),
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
                    ],
                  )),
                  Expanded(child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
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
                    ],
                  )),
                ],),
                SizedBox(height: 10.h),
                _titleWidget('Relational Intentions'),
                CustomDropDown(
                  selectedOption: _selectedRelationOption,
                  options: _relationOptions,
                  icon: Icon(
                    Icons.keyboard_arrow_down_rounded,
                    size: 24,
                    color: AppColors.border,
                  ),
                  onChanged: (value) {
                    setState(() {
                      _selectedRelationOption = value;
                    });
                  },
                  validator: (value) => value == null ? 'Select' : null,
                  hintText: Text("Select"),
                ),
                SizedBox(height: 10.h),
                _titleWidget('Fashion Style'),
                CustomDropDown(
                  selectedOption: _selectedFashionOption,
                  options: _fashionOptions,
                  icon: Icon(
                    Icons.keyboard_arrow_down_rounded,
                    size: 24,
                    color: AppColors.border,
                  ),
                  onChanged: (value) {
                    setState(() {
                      _selectedFashionOption = value;
                    });
                  },
                  validator: (value) => value == null ? 'Select' : null,
                  hintText: Text("Select"),
                ),
                SizedBox(height: 10.h),
                _titleWidget('Physical Activity'),
                CustomDropDown(
                  selectedOption: _selectedPhysicalOption,
                  options: _physicalOptions,
                  icon: Icon(
                    Icons.keyboard_arrow_down_rounded,
                    size: 24,
                    color: AppColors.border,
                  ),
                  onChanged: (value) {
                    setState(() {
                      _selectedPhysicalOption = value;
                    });
                  },
                  validator: (value) => value == null ? 'Select' : null,
                  hintText: Text("Select"),
                ),
                SizedBox(height: 10.h),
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
                  min: 18,
                  max: 100,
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
                SizedBox(height: 10.h),
                InputFieldVTwo(
                  hintText: 'City, State',
                  title: 'Location',
                  controller: _locationController,
                  error: _locationError,
                  readOnly: true,
                  onTap: () {
        
                    Navigator.push(context, MaterialPageRoute(builder: (context) =>  GoogleMapScreen(
                      apiKey: "AIzaSyC8DeqOM4oFzpQUckSYy6OLBJpWC3ihlqE",
                      withScaffold: true,
                      onLocationSelect: (value) {
                          _locationController.text = value.name;
                          placeID = value.placeId;
                          latitude = value.position.latitude.toString();
                          longitude = value.position.longitude.toString();

                        Navigator.pop(context);
        
        
                      },
                    ),
                    )
                    );
                  },
        
                ),
                SizedBox(height: 20.h),
                PrimaryButton(
                  loading:  authProvider.updateProfileLoading,
                  text: 'Update Profile',
                  onTap: () async {
                  await  validateAndSubmit();
                  },
                ),
                SizedBox(height: 10.h),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
