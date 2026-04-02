import 'package:cached_network_image/cached_network_image.dart';
import 'package:christian_dating_app/features/match/presentation/screen/like_request_screen.dart';
import 'package:christian_dating_app/features/match/presentation/screen/matches_list_screen.dart';
import '../../../../core/constants/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';

class MatchScreen extends StatefulWidget {
  const MatchScreen({super.key});

  @override
  State<MatchScreen> createState() => _MatchScreenState();
}

class _MatchScreenState extends State<MatchScreen>
    with SingleTickerProviderStateMixin {
  String _selectedOption = 'Matches';

  late TabController _tabController;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 2, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20.0),
      child: Column(
        children: [
          Container(
            width: 284.w,
            height: 44.w,
            child: Stack(
              children: [
                AnimatedPositioned(
                  duration: const Duration(milliseconds: 272),
                  left: _selectedOption == 'Matches' ? 0 : 284.w / 2,
                  child: Container(
                    width: 284.w / 2,
                    height: 44.w,
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(24.r),
                      boxShadow: [
                        BoxShadow(
                          color: Color(0xff242424).withValues(alpha: 0.1),
                          blurRadius: 20.w,
                        ),
                      ],
                    ),
                  ),
                ),
                Row(
                  children: [
                    GestureDetector(
                      onTap: () {
                        setState(() {
                          _selectedOption = 'Matches';
                        });
                        _tabController.animateTo(0);
                      },
                      behavior: HitTestBehavior.translucent,
                      child: Container(
                        width: 284.w / 2,
                        height: 44.w,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(24.r),
                        ),
                        child: Row(
                          spacing: 12.w,
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text(
                              'Matches',
                              style: TextStyle(
                                color: AppColors.text,
                                fontSize: 14.sp,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                            Icon(Icons.favorite_border, size: 18),
                          ],
                        ),
                      ),
                    ),
                    GestureDetector(
                      onTap: () {
                        setState(() {
                          _selectedOption = 'Like';
                        });
                        _tabController.animateTo(1);
                      },
                      behavior: HitTestBehavior.translucent,
                      child: Container(
                        width: 284.w / 2,
                        height: 44.w,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(24.r),
                        ),
                        child: Row(
                          spacing: 12.w,
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text(
                              'Like',
                              style: TextStyle(
                                color: AppColors.text,
                                fontSize: 14.sp,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                            Icon(Icons.remove_red_eye_outlined, size: 18),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),

          Expanded(
            child: Padding(
              padding: const EdgeInsets.only(top: 8.0),
              child: TabBarView(
                controller: _tabController,
                children: [MatchesListScreen(), LikeRequestScreen()],
              ),
            ),
          ),
          // SafeArea(child: SizedBox(height: 36.h), bottom: false),
          // Row(
          //   mainAxisAlignment: MainAxisAlignment.center,
          //   children: [
          //     _option(
          //       name: 'Matches',
          //       count: 5,
          //       icon: 'assets/icons/heart.svg',
          //     ),
          //     SizedBox(width: 12.w),
          //     _option(name: 'Liked', count: 3, icon: 'assets/icons/eye.svg'),
          //   ],
          // ),
          // SizedBox(height: 24.h),
          // ..._matchList.map((item) {
          //   if (_selectedOption == 'Matches') {
          //     return _matchItem(model: item);
          //   } else {
          //     return _likedItem(model: item);
          //   }
          // }).toList(),
          // SizedBox(height: 36.h),
        ],
      ),
    );
  }
}
