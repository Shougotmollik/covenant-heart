import 'package:christian_dating_app/features/auth/presentation/provider/auth_provider.dart';
import 'package:christian_dating_app/features/home/presentation/provider/home_provider.dart';
import 'package:christian_dating_app/features/message/socket_service.dart';
import 'package:christian_dating_app/features/subscription/subscription_provider.dart';
import 'package:dio_refresh/dio_refresh.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import '../../core/app/app_prefs.dart';
import '../../core/constants/app_colors.dart';
import 'package:christian_dating_app/routes.dart';
import 'package:flutter_svg/svg.dart';
import '../../service_locator.dart';





class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {

  late final AppPreferences _appPrefs;
  late final TokenManager _tokenManager;
  late final SocketService _socketService;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) async{


      _appPrefs = instance<AppPreferences>();
      _tokenManager = instance<TokenManager>();
      _socketService= instance<SocketService>();
      if(_appPrefs.accessToken != null && _appPrefs.refreshToken != null){
        _tokenManager.setToken(TokenStore(accessToken: _appPrefs.accessToken, refreshToken: _appPrefs.refreshToken));
        final authProvider = context.read<AuthProvider>();
        final homeProvider = context.read<HomeProvider>();
        await authProvider.retrieveUserProfile();
        // await homeProvider.getAdvertisement();
        if (authProvider.retrieveUserModelError.isEmpty && authProvider.userModel != null && !authProvider.retrieveUserModelLoading ){
          final token = _appPrefs.accessToken;
          if (token != null) {
           _socketService.connect(token);
          }
          final subscriptionProvider = context.read<SubscriptionProvider>();
          await subscriptionProvider.checkSubscriptionStatus();
          if(mounted){
          context.go(CustomRouts.home);
          }
        }else{
          if(mounted) {
            context.go(CustomRouts.signIn);
          }
        }
      }else{
        if(mounted) {
          context.go(CustomRouts.signIn);
        }
      }
    },);
  }



  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.surface,
      body: SizedBox(
        width: double.infinity,
        height: double.infinity,
        child: Stack(
          children: [
            Image.asset(
              'assets/images/splash_bg.png',
              width: double.infinity,
              height: double.infinity,
              fit: BoxFit.cover,
            ),
            Container(
              width: double.infinity,
              height: double.infinity,
              color: Color(0xff513721).withValues(alpha: 0.6),
            ),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 20.w),
              child: Column(
                children: [
                  SizedBox(height: 0.25.sh),
                  Text(
                    'Welcome to',
                    style: TextStyle(
                      color: AppColors.white,
                      fontSize: 24.sp,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  SizedBox(height: 24.h),
                  SvgPicture.asset('assets/icons/logo.svg', width: 0.65.sw),
                  SizedBox(height: 12.h),
                  Text(
                    'Covenant',
                    style: TextStyle(
                      color: AppColors.white,
                      fontSize: 40.sp,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  Text(
                    'Hearts Dating',
                    style: TextStyle(
                      color: AppColors.white,
                      fontSize: 40.sp,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  SizedBox(height: 12.h),
                  Text(
                    'Where hearts meets in convenant, not convenience.',
                    style: TextStyle(
                      color: AppColors.white,
                      fontSize: 20.sp,
                      fontWeight: FontWeight.w600,
                    ),
                    textAlign: TextAlign.center,
                  ),
                  Spacer(),
                  // SafeArea(
                  //   child: PrimaryButton(
                  //     text: 'Begin your journey',
                  //     onTap: () {
                  //       myRoutes.go(CustomRouts.welcomeScreen);
                  //     },
                  //   ),
                  // ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
