import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_colors.dart';
import 'package:christian_dating_app/model/person.dart';
import 'package:christian_dating_app/routes.dart';
import 'package:christian_dating_app/view/home_navigator/home/profile_details.dart';
import 'package:christian_dating_app/view/home_navigator/home/widgets/swipe_card.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:flutter_card_swiper/flutter_card_swiper.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  List<Person> people = [
    Person(
      id: 1,
      name: 'Liam',
      age: 28,
      images: [
        'https://media.themoviedb.org/t/p/w500/5ydZ6TluPtxlz5G8nlWMB7SGmow.jpg',
        'https://comingsoon.ae/wp-content/uploads/2025/04/comingsoon.ae-andrew-garfield-2025-04-07_18-46-36_150897.jpg',
        'https://images.mubicdn.net/images/cast_member/24666/cache-194236-1610749412/image-w856.jpg',
      ],
      address: 'Puran Dhaka',
      faithLevel: 'Christian',
      interest: ['Cooking', 'Cleaning'],
    ),
    Person(
      id: 2,
      name: 'Emma',
      age: 25,
      images: [
        'https://i.pinimg.com/736x/7e/33/57/7e3357cfb8ee9bf31cf2a5b427b50a92.jpg',
        'https://m.media-amazon.com/images/M/MV5BMTQ3ODE2NTMxMV5BMl5BanBnXkFtZTgwOTIzOTQzMjE@._V1_.jpg',
        'https://hips.hearstapps.com/hmg-prod/images/Emma-Watson_GettyImages-619546914.jpg?crop=1xw:1.0xh;center,top&resize=640:*',
      ],
      address: 'Puran Dhaka',
      faithLevel: 'Christian',
      interest: ['Cooking', 'Cleaning'],
    ),
    Person(
      id: 3,
      name: 'Mia',
      age: 22,
      images: [
        'https://www.mnp.ca/-/media/foundation/integrations/personnel/2020/12/16/13/57/personnel-image-4483.jpg?h=800&iar=0&w=600&hash=833D605FDB6AC3C2D2915F6BF8B4ADA4',
        'https://cdn-images.fleetnews.co.uk/thumbs/960x960/web-clean/1/root/pearson-appointed-chief-operating-officer-bca-uk-remarketing.jpg',
        'https://www.mnp.ca/-/media/foundation/integrations/personnel/2020/12/16/13/57/personnel-image-4483.jpg?h=800&iar=0&w=600&hash=833D605FDB6AC3C2D2915F6BF8B4ADA4',
      ],
      address: 'Puran Dhaka',
      faithLevel: 'Christian',
      interest: ['Cooking', 'Cleaning'],
    ),
  ];

  CardSwiperController _cardSwiperController = CardSwiperController();

  @override
  void dispose() {
    _cardSwiperController.dispose();
    super.dispose();
  }

  Widget _matchContainer(int index) {
    return Container(
      width: 1.sw - 40.w,
      height: ((1.sw - 40.w) * 16) / 9,
      padding: EdgeInsets.all(12.w),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12.r),
        color: AppColors.containerBg,
        boxShadow: [
          BoxShadow(
            color: Color(0xff242424).withValues(alpha: 0.1),
            blurRadius: 20.w,
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 1.sw - 40.w - 24.w,
            height: ((1.sw - 40.w - 24.w) * 4) / 3,
            child: SwipeCard(
              width: 1.sw - 40.w - 24.w,
              person: people[index],
              onDisLicked: () {
                _cardSwiperController.swipe(CardSwiperDirection.left);
              },
              onLiked: () {
                _cardSwiperController.swipe(CardSwiperDirection.right);
              },
              onUserTapped: () {
                Navigator.of(context).push(
                  MaterialPageRoute(
                    builder: (context) {
                      return ProfileDetails(profile: people[index]);
                    },
                  ),
                );
              },
            ),
          ),
          SizedBox(height: 18.h),
          GestureDetector(
            onTap: () {
              Navigator.of(context).push(
                MaterialPageRoute(
                  builder: (context) {
                    return ProfileDetails(profile: people[index]);
                  },
                ),
              );
            },
            child: Text(
              '${people[index].name}, ${people[index].age}',
              style: TextStyle(
                color: AppColors.text,
                fontSize: 18.sp,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
          Text(
            '${people[index].address}',
            style: TextStyle(color: AppColors.hintText, fontSize: 14.sp),
          ),
          SizedBox(height: 18.h),
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Row(
              spacing: 12.w,
              children: people[index].interest.map((item) {
                return Container(
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(12.r),
                    color: AppColors.border.withValues(alpha: 0.3),
                  ),
                  padding: EdgeInsets.symmetric(
                    vertical: 8.w,
                    horizontal: 16.w,
                  ),
                  child: Text(
                    item,
                    style: TextStyle(
                      color: AppColors.text,
                      fontSize: 12.sp,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                );
              }).toList(),
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      height: double.infinity,
      color: AppColors.surface,
      child: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SafeArea(
              bottom: false,
              child: Padding(
                padding: EdgeInsets.symmetric(horizontal: 20.w),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    SvgPicture.asset('assets/icons/logo.svg', width: 48.w),
                    GestureDetector(
                      onTap: () {
                        myRoutes.push(CustomRouts.notifications);
                      },
                      child: SvgPicture.asset(
                        'assets/icons/notification.svg',
                        width: 24.w,
                      ),
                    ),
                  ],
                ),
              ),
            ),
            SizedBox(height: 18.h),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 20.w),
              child: Text(
                'Welcome Back,',
                style: TextStyle(
                  color: AppColors.text,
                  fontWeight: FontWeight.w600,
                  fontSize: 20.sp,
                ),
              ),
            ),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 20.w),
              child: Text(
                'Moana',
                style: TextStyle(
                  color: AppColors.text,
                  fontWeight: FontWeight.w600,
                  fontSize: 20.sp,
                ),
              ),
            ),
            SizedBox(height: 24.h),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 20.w),
              child: Text(
                'In quietness and trust shall be your strength.',
                style: TextStyle(color: AppColors.text, fontSize: 16.sp),
              ),
            ),
            SizedBox(height: 4.h),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 20.w),
              child: Text(
                'Isaiah 30:14',
                style: TextStyle(
                  color: AppColors.text,
                  fontWeight: FontWeight.w600,
                  fontSize: 16.sp,
                ),
              ),
            ),
            SizedBox(height: 24.h),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 20.w),
              child: Text(
                'Find your match',
                style: TextStyle(
                  color: AppColors.text,
                  fontWeight: FontWeight.w600,
                  fontSize: 20.sp,
                ),
              ),
            ),
            Container(
              height: ((1.sw - 40.w) * 16.5) / 9,
              child: CardSwiper(
                cardsCount: people.length,
                controller: _cardSwiperController,
                onSwipe: (previousIndex, currentIndex, direction) {
                  if (direction == CardSwiperDirection.left) {
                    return true;
                  } else if (direction == CardSwiperDirection.right) {
                    return true;
                  } else {
                    return false;
                  }
                },
                cardBuilder:
                    (context, index, percentThresholdX, percentThresholdY) {
                      return _matchContainer(index);
                    },
              ),
            ),
            SizedBox(height: 36.h),
          ],
        ),
      ),
    );
  }
}
