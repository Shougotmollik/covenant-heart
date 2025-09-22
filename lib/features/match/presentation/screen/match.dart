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
            height: 40,
            decoration: BoxDecoration(
              // color: Color(0xFFF3F3F3),
              borderRadius: BorderRadius.circular(10),
              border: Border.all(
                color: Color(0xFFC9C9C9)

              )
            ),
            child: TabBar(
              controller: _tabController,
              labelColor: Colors.white,
              unselectedLabelColor: Colors.grey,
              indicatorSize: TabBarIndicatorSize.tab,
              dividerHeight: 0,
              indicator: BoxDecoration(
                color: AppColors.primary,
                borderRadius: BorderRadius.circular(10),
              ),
              tabs: const [
                Tab(
                  child: Row(
                    spacing: 10,
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [Text("Matches"), Icon(Icons.favorite_border,size: 18,)],
                  ),
                ),
                Tab(
                  child: Row(
                    spacing: 10,
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [Text("Like"), Icon(Icons.remove_red_eye_outlined,size: 18)],
                  ),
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
