import 'package:christian_dating_app/features/prayer/presentation/screen/prayer.dart';

import '../core/constants/app_colors.dart';
import 'package:christian_dating_app/features/home/presentation/screen/home.dart';
import 'package:christian_dating_app/features/match/presentation/screen/match.dart';
import 'package:christian_dating_app/view/home_navigator/message/message.dart';
import 'package:christian_dating_app/view/home_navigator/prayer/prayer.dart';
import 'package:christian_dating_app/features/auth/presentation/screens/profile.dart';
import 'package:christian_dating_app/widgets/bottom_nav.dart';
import 'package:flutter/material.dart';

class HomeNavigator extends StatefulWidget {
  final int selectedPage;
  const HomeNavigator({super.key, required this.selectedPage});

  @override
  State<HomeNavigator> createState() => _HomeNavigatorState();
}

class _HomeNavigatorState extends State<HomeNavigator> {
  late int _selectedTab = widget.selectedPage;
  late PageController _pageController = PageController(
    initialPage: _selectedTab,
  );

  List<Widget> _pages = [
    HomeScreen(),
    MatchScreen(),
    Prayer(),
    MessageScreen(),
    ProfileScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return WillPopScope(
      onWillPop: () async {
        if (_selectedTab == 0) {
          return true;
        } else {
          _pageController.jumpToPage(0);

          setState(() {
            _selectedTab = 0;
          });
          return false;
        }
      },
      child: Scaffold(

        body: SafeArea(
          child: Container(
            width: double.infinity,
            height: double.infinity,
            color: AppColors.surface,
            child: Column(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                Expanded(
                  child: Container(
                    width: double.infinity,
                    height: double.infinity,
                    child: PageView(
                      physics: NeverScrollableScrollPhysics(),
                      controller: _pageController,
                      pageSnapping: true,
                      onPageChanged: (value) async {
                        setState(() {
                          _selectedTab = value;
                        });
                      },
                      children: _pages,
                    ),
                  ),
                ),
                CustomBottomNav(
                  selectedTab: _selectedTab,
                  onTabChange: (index) async {
                    _pageController.jumpToPage(index);
          
                    setState(() {
                      _selectedTab = index;
                    });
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
