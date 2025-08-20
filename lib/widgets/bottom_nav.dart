import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:christian_dating_app/constants/app_colors.dart';

class CustomBottomNav extends StatefulWidget {
  final int selectedTab;
  final void Function(int index)? onTabChange;

  const CustomBottomNav({
    super.key,
    required this.selectedTab,
    this.onTabChange,
  });

  @override
  State<CustomBottomNav> createState() => CustomBottomNavState();
}

class CustomBottomNavState extends State<CustomBottomNav> {
  List<String> _tabs = ['Home', 'Match', 'Prayer', 'Message', 'Profile'];

  @override
  void initState() {
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.only(top: 12.h, bottom: 12.h),
      decoration: BoxDecoration(
        color: AppColors.surface,
        border: Border(top: BorderSide(color: AppColors.border)),
      ),
      child: SafeArea(
        top: false,
        bottom: true,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: _tabs.asMap().entries.map((entry) {
            final item = entry.value;
            final index = entry.key;

            return GestureDetector(
              onTap: () {
                widget.onTabChange?.call(index);
              },
              child: AnimatedContainer(
                duration: Duration(milliseconds: 272),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(12.r),
                  color: widget.selectedTab == index
                      ? AppColors.primary
                      : AppColors.primary.withValues(alpha: 0),
                ),
                width: 68.w,
                height: 56.w,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    SvgPicture.asset(
                      'assets/icons/bottom_nav/${item.toLowerCase()}.svg',
                      width: 20.w,
                      height: 20.w,
                      color: widget.selectedTab == index ? Colors.white : null,
                    ),
                    SizedBox(height: 4.h),
                    Text(
                      item,
                      style: TextStyle(
                        color: widget.selectedTab == index
                            ? Colors.white
                            : AppColors.hintText,
                        fontSize: 12.sp,
                      ),
                    ),
                  ],
                ),
              ),
            );
          }).toList(),
        ),
      ),
    );
  }
}
