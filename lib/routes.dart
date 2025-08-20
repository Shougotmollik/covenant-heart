import 'package:christian_dating_app/view/auth/auth_chose.dart';
import 'package:christian_dating_app/view/auth/complete_preference.dart';
import 'package:christian_dating_app/view/auth/complete_profile.dart';
import 'package:christian_dating_app/view/auth/forgot_password/enter_code.dart';
import 'package:christian_dating_app/view/auth/forgot_password/enter_email.dart';
import 'package:christian_dating_app/view/auth/forgot_password/reset_password.dart';
import 'package:christian_dating_app/view/auth/sign_in.dart';
import 'package:christian_dating_app/view/auth/sign_up.dart';
import 'package:christian_dating_app/view/auth/sign_up_validation.dart';
import 'package:christian_dating_app/view/auth/uoload_photos.dart';
import 'package:christian_dating_app/view/home_navigator.dart';
import 'package:christian_dating_app/view/home_navigator/prayer/create_prayer.dart';
import 'package:christian_dating_app/view/home_navigator/prayer/prayer_list.dart';
import 'package:christian_dating_app/view/splash_screen.dart';
import 'package:christian_dating_app/view/welcome_screen.dart';
import 'package:go_router/go_router.dart';
import 'package:shared_preferences/shared_preferences.dart';

Future<bool> isSingedIn() async {
  SharedPreferences localStorage = await SharedPreferences.getInstance();
  String? accessToken = localStorage.getString('access_token');

  if (accessToken != null) {
    return true;
  } else {
    return false;
  }
}

class CustomRouts {
  const CustomRouts._();

  static final String splash = '/';
  static final String welcomeScreen = '/welcome';
  static final String authChose = '/auth-chose';

  //AUTH
  static const signUp = '/auth/sign-up';
  static const signUpVerification = '/auth/sign-up-verification';
  static const signIn = '/auth/sign-in';
  static final String forgotPasswordEnterEmail =
      '/auth/forgot-password/enter-email';
  static final String forgotPasswordEnterCode =
      '/auth/forgot-password/enter-code';
  static final String forgotPasswordRestore =
      '/auth/forgot-password/reset-password';
  static const uploadPhotos = '/auth/upload-photos';
  static const completeProfile = '/auth/complete-profile';
  static const completePreference = '/auth/complete-preference';

  //HOME
  static const home = '/home';

  //MORE
  static const createPrayers = '/create-prayers';
  static const prayerList = '/prayer-list';
}

final myRoutes = GoRouter(
  routes: [
    GoRoute(
      path: CustomRouts.splash,
      builder: (context, state) {
        return const HomeNavigator(selectedPage: 0);
      },
    ),
    GoRoute(
      path: CustomRouts.welcomeScreen,
      builder: (context, state) {
        return const WelcomeScreen();
      },
    ),
    GoRoute(
      path: CustomRouts.authChose,
      builder: (context, state) {
        return const AuthChoseScreen();
      },
    ),

    //AUTH
    GoRoute(
      path: CustomRouts.signUp,
      builder: (context, state) => const SignUpScreen(),
    ),
    GoRoute(
      path: CustomRouts.signUpVerification,
      builder: (context, state) {
        // Access parameters using Get.parameters or Get.arguments
        final email = state.uri.queryParameters['email'];

        return SignUpVerification(emailAddress: email!);
      },
    ),
    GoRoute(
      path: CustomRouts.signIn,
      builder: (context, state) => const SignInScreen(),
    ),
    GoRoute(
      path: CustomRouts.forgotPasswordEnterEmail,
      builder: (context, state) => const EnterEmail(),
    ),
    GoRoute(
      path: CustomRouts.forgotPasswordEnterCode,
      builder: (context, state) {
        final email = state.uri.queryParameters['email'];
        return EnterCode(emailAddress: email!);
      },
    ),
    GoRoute(
      path: CustomRouts.forgotPasswordRestore,
      builder: (context, state) {
        final token = state.uri.queryParameters['token'];
        return ResetPassword(token: token!);
      },
    ),

    GoRoute(
      path: CustomRouts.uploadPhotos,
      builder: (context, state) {
        return UploadPhotosScreen();
      },
    ),
    GoRoute(
      path: CustomRouts.completeProfile,
      builder: (context, state) {
        return CompleteProfileScreen();
      },
    ),
    GoRoute(
      path: CustomRouts.completePreference,
      builder: (context, state) {
        return CompletePreferenceScreen();
      },
    ),

    //Home
    GoRoute(
      path: CustomRouts.home,
      builder: (context, state) {
        return HomeNavigator(selectedPage: 0);
      },
    ),

    //More
    GoRoute(
      path: CustomRouts.createPrayers,
      builder: (context, state) {
        return CreatePrayer();
      },
    ),
    GoRoute(
      path: CustomRouts.prayerList,
      builder: (context, state) {
        return PrayerList();
      },
    ),
  ],
);
