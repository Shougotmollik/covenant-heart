import 'dart:developer';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../core/constants/app_colors.dart';
import '../../data/model/country_model.dart';

class CountryPickerWidget extends StatefulWidget {
  final List<CountryModel> allCountries;
  final CountryModel? selectedCountry;
  final Function(CountryModel) onSelected;

  const CountryPickerWidget({
    super.key,
    required this.allCountries,
    required this.selectedCountry,
    required this.onSelected,
  });

  @override
  State<CountryPickerWidget> createState() =>
      _CountryPickerWidgetState();
}


class _CountryPickerWidgetState extends State<CountryPickerWidget> {
  late List<CountryModel> filteredCountries;
  final TextEditingController _searchController = TextEditingController();

  @override
  void initState() {
    super.initState();
    filteredCountries = List.from(widget.allCountries)
      ..sort((a, b) => a.name.compareTo(b.name));

  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  String _getFlagEmoji(String countryCode) {
    final code = countryCode.toUpperCase();
    return String.fromCharCodes(
      code.codeUnits.map((c) => 0x1F1E6 - 65 + c),
    );
  }



  void _showCountryPickerDialog(BuildContext context) {
    // Reset list when dialog opens
    filteredCountries = List.from(widget.allCountries)
      ..sort((a, b) => a.name.compareTo(b.name));

    showDialog(
      context: context,
      builder: (_) {
        return StatefulBuilder(
          builder: (context, setDialogState) {


            void _filterCountries() {
              final query = _searchController.text.toLowerCase();
              log(query);
              setDialogState(() {
                if (query.isEmpty) {
                  // show all countries if search is empty
                  filteredCountries = List.from(widget.allCountries)
                    ..sort((a, b) => a.name.compareTo(b.name));
                } else {
                  filteredCountries = widget.allCountries
                      .where((country) =>
                  country.name.toLowerCase().contains(query))
                      .toList()
                    ..sort((a, b) => a.name.compareTo(b.name));
                  log(filteredCountries.toString());
                }
              });
            }

            return Dialog(
              insetPadding: EdgeInsets.symmetric(horizontal: 24.w),
              backgroundColor: AppColors.surface,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(8.r),
              ),
              child: Container(
                padding: EdgeInsets.all(16.r),
                height: 400.h,
                child: Column(
                  children: [
                    TextField(
                      controller: _searchController,
                      decoration: InputDecoration(
                        hintText: 'Search country',
                        prefixIcon: Icon(Icons.search,
                            size: 20.sp, color: Colors.black),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(8.r),
                          borderSide:
                          BorderSide(color: Colors.grey, width: 1.5),
                        ),
                        contentPadding: EdgeInsets.symmetric(
                          horizontal: 12.w,
                          vertical: 12.h,
                        ),
                        hintStyle: TextStyle(
                          fontSize: 14.sp,
                          color: Colors.black.withOpacity(0.7),
                        ),
                      ),
                      onChanged: (_) => _filterCountries(),
                    ),
                    SizedBox(height: 12.h),
                    Expanded(
                      child: filteredCountries.isEmpty
                          ? Center(
                        child: Text('No countries found',
                            style: TextStyle(fontSize: 14.sp)),
                      )
                          : ListView.builder(
                        itemCount: filteredCountries.length,
                        itemBuilder: (_, index) {
                          final country = filteredCountries[index];
                          final isSelected =
                              widget.selectedCountry?.code ==
                                  country.code;

                          return ListTile(
                            contentPadding: EdgeInsets.symmetric(
                              horizontal: 8.w,
                              vertical: 2.h,
                            ),
                            title: Row(
                              children: [
                                Text(
                                  _getFlagEmoji(country.code),
                                  style: TextStyle(fontSize: 16.sp),
                                ),
                                SizedBox(width: 8.w),
                                Expanded(
                                  child: Text(
                                    country.name,
                                    style:
                                    TextStyle(fontSize: 14.sp),
                                  ),
                                ),
                              ],
                            ),
                            trailing: isSelected
                                ? Icon(Icons.done,
                                size: 18.sp, color: Colors.black)
                                : SizedBox(width: 18.sp),
                            onTap: () {
                              Navigator.pop(context);
                              widget.onSelected(country);
                              _searchController.clear();
                              setState(() {
                                filteredCountries =
                                List.from(widget.allCountries)
                                  ..sort((a, b) =>
                                      a.name.compareTo(b.name));
                              });
                            },
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(8.r),
                            ),
                          );
                        },
                      ),
                    ),
                  ],
                ),
              ),
            );
          },
        );
      },
    );
  }



  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => _showCountryPickerDialog(context),
      child: InputDecorator(
        decoration: InputDecoration(
          hintText: "Select Country",
          hintStyle: TextStyle(
            fontSize: 14.sp,
            color: const Color(0xFF0F172A),
            fontWeight: FontWeight.w400,
          ),
          filled: false,
          contentPadding: EdgeInsets.symmetric(
            horizontal: 12.w,
            vertical: 14.h,
          ),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(5.r),
            borderSide: BorderSide(color: AppColors.border),
          ),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(5.r),
            borderSide: BorderSide(color: AppColors.border),
          ),
          focusedBorder:  OutlineInputBorder(
            borderRadius: BorderRadius.circular(5.r),
            borderSide: BorderSide(color: AppColors.border),
          ),
          errorBorder:  OutlineInputBorder(
            borderRadius: BorderRadius.circular(5.r),
            borderSide: BorderSide(color: Colors.red),
          ),
          disabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(5.r),
            borderSide: BorderSide(color: AppColors.border),
          ),
          focusedErrorBorder:  OutlineInputBorder(
            borderRadius: BorderRadius.circular(5.r),
            borderSide: BorderSide(color: Colors.red),
          )
        ),
        child: Row(
          children: [
            if (widget.selectedCountry != null)
              Text(
                _getFlagEmoji(widget.selectedCountry!.code),
                style: TextStyle(fontSize: 16.sp),
              ),
            if (widget.selectedCountry != null) SizedBox(width: 8.w),
            Text(
              widget.selectedCountry?.name ?? 'Select Country',
              style: TextStyle(
                fontSize: 14.sp,
                color: widget.selectedCountry == null
                    ? Colors.grey
                    : Colors.black,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

