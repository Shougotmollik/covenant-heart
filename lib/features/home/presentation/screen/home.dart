import 'dart:math';
import 'package:christian_dating_app/features/auth/presentation/provider/auth_provider.dart';
import 'package:christian_dating_app/features/home/presentation/provider/home_provider.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import '../../../../core/constants/app_colors.dart';
import 'package:christian_dating_app/routes.dart';
import 'package:christian_dating_app/features/home/presentation/widgets/swipe_card.dart';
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

  @override
  void initState() {
    WidgetsBinding.instance.addPostFrameCallback((_) async {
      final homeProvider = context.read<HomeProvider>();
      await homeProvider.getProfileCard();
      if(homeProvider.advertisementModel!=null){
        _showBannerDialog(context,homeProvider);
      }
      final error = homeProvider.lastLikeDislikeError;
      if (error != null) {
        if (mounted) {
          ScaffoldMessenger.of(
            context,
          ).showSnackBar(SnackBar(content: Text(error)));
        }
        homeProvider.clearLastLikeDislikeError();
      }
    });
    super.initState();
  }


  @override
  void dispose() {
    super.dispose();
  }







  // void _showBannerDialog(BuildContext context , HomeProvider homeProvider) {
  //   showDialog(
  //     context: context,
  //     barrierDismissible: false,
  //     builder: (context) {
  //       return Dialog(
  //         backgroundColor: Colors.transparent,
  //         insetPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 24),
  //
  //         child: Stack(
  //           alignment: Alignment.topRight,
  //           children: [
  //
  //             ClipRRect(
  //               borderRadius: BorderRadius.circular(16),
  //               child: Image.network(
  //                 homeProvider.advertisementModel!.banner,
  //                 fit: BoxFit.cover,
  //               ),
  //             ),
  //             Positioned(
  //               top: 8,
  //               right: 8,
  //               child: InkWell(
  //                 onTap: () {
  //                   homeProvider.clearAdvertisement();
  //                   Navigator.of(context).pop();
  //                 },
  //                 child: Container(
  //                   decoration: const BoxDecoration(
  //                     color: Colors.black54,
  //                     shape: BoxShape.circle,
  //                   ),
  //                   padding: const EdgeInsets.all(4),
  //                   child: const Icon(
  //                     Icons.close,
  //                     color: Colors.white,
  //                     size: 18,
  //                   ),
  //                 ),
  //               ),
  //             ),
  //
  //
  //           ],
  //         ),
  //       );
  //     },
  //   );
  // }
  void _showBannerDialog(BuildContext context , HomeProvider homeProvider) {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) {
        return Dialog.fullscreen(
          backgroundColor: Colors.transparent,

          child: Stack(
            alignment: Alignment.topRight,
            fit: StackFit.expand,
            children: [

              ClipRRect(
                borderRadius: BorderRadius.circular(16),
                child: Image.network(
                  homeProvider.advertisementModel!.banner,
                  fit: BoxFit.fitWidth,
                ),
              ),

              Positioned(
                top: 8,
                right: 8,
                child: InkWell(
                  onTap: () {
                    homeProvider.clearAdvertisement();
                    Navigator.of(context).pop();
                  },
                  customBorder: CircleBorder(),
                  child: Container(
                    decoration: const BoxDecoration(
                      color: Colors.black54,
                      shape: BoxShape.circle,
                    ),
                    padding: const EdgeInsets.all(4),
                    child: const Icon(
                      Icons.close,
                      color: Colors.white,
                      size: 18,
                    ),
                  ),
                ),
              ),

            ],
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {

    final authProvider=context.watch<AuthProvider>();
    final homeProvider=context.watch<HomeProvider>();
    final size=MediaQuery.sizeOf(context);

    return Container(
      width: double.infinity,
      height: double.infinity,
      color: AppColors.surface,
      child: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          spacing: 10,
          children: [
             Padding(
                padding: EdgeInsets.symmetric(horizontal: 20.w),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    SvgPicture.asset('assets/icons/logo.svg', width: 48.w),
                    GestureDetector(
                      onTap: () {
                        context.push(CustomRouts.notifications);
                      },
                      child: SvgPicture.asset(
                        'assets/icons/notification.svg',
                        width: 24.w,
                      ),
                    ),
                  ],
                ),
              ),

            Padding(
              padding: EdgeInsets.symmetric(horizontal: 20.w),
              child: Text(
                'Welcome Back, ${authProvider.userModel!.fullName}',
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
               authProvider.userModel!.scripture,
                style: TextStyle(color: AppColors.text, fontSize: 16.sp),
              ),
            ),



            // Padding(
            //   padding: EdgeInsets.symmetric(horizontal: 20.w),
            //   child: Text(
            //     'Isaiah 30:14',
            //     style: TextStyle(
            //       color: AppColors.text,
            //       fontWeight: FontWeight.w600,
            //       fontSize: 16.sp,
            //     ),
            //   ),
            // ),



            Padding(
              padding: EdgeInsets.symmetric(horizontal: 20.w),
              child: Text(
                'Find your Match',
                style: TextStyle(
                  color: AppColors.text,
                  fontWeight: FontWeight.w600,
                  fontSize: 24.sp,
                ),
              ),
            ),
            Container(
              height: size.height*0.7,
              child:homeProvider.profileCardLoading || homeProvider.fetchAdding?
              Center(child: CircularProgressIndicator(),):
                  homeProvider.profileCardModel.isEmpty?
                  Center(
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      mainAxisAlignment: MainAxisAlignment.center,
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        Text(
                          'No more profiles!',
                          style: TextStyle(
                            fontSize: 24.sp,
                            fontWeight: FontWeight.w700,
                            color: Colors.black,
                          ),
                        ),
                        SizedBox(height: 8.h),
                        SizedBox(
                          width: 0.75.sw,
                          child: Text(
                            'No more profiles available at the moment, please come back again later.',
                            style: TextStyle(
                              fontSize: 14.sp,
                              fontWeight: FontWeight.w400,
                              color: Colors.black.withValues(alpha: 0.7),
                            ),
                            textAlign: TextAlign.center,
                          ),
                        ),
                      ],
                    ),
                  ):
              CardSwiper(
                cardsCount: homeProvider.profileCardModel.length,
                controller: homeProvider.controller,
                numberOfCardsDisplayed: max(1, homeProvider.profileCardModel.length,),
                onSwipe: (previousIndex, currentIndex, direction) {
                  if (direction == CardSwiperDirection.left) {
                    homeProvider.enqueueAction(
                      homeProvider.profileCardModel[previousIndex].userId,
                      SwipeActionType.dislike,
                    );
                    return true;
                  } else if (direction == CardSwiperDirection.right) {
                    homeProvider.enqueueAction(
                      homeProvider.profileCardModel[previousIndex].userId,
                      SwipeActionType.like,
                    );
                    return true;
                  } else {
                    return false;
                  }
                },
                cardBuilder: (context, index, percentThresholdX, percentThresholdY,) {
                  return SwipeCard(
                    profileCardModel: homeProvider.profileCardModel[index],
                    onDisLicked: () {
                      homeProvider.controller.swipe(CardSwiperDirection.left,);
                    },
                    onLiked: () {
                      homeProvider.controller.swipe(CardSwiperDirection.right,);
                    },
                    onUserTapped: () {
                      context.push(
                        CustomRouts.profileDetails,
                        extra: homeProvider.profileCardModel[index],
                      );
                    },
                  );
                },

                isLoop: false,
                onEnd: () {
                  homeProvider.clearUsers();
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
