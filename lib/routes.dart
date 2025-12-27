import 'package:christian_dating_app/features/auth/presentation/screens/help_information.dart';
import 'package:christian_dating_app/features/auth/presentation/screens/notifications.dart';
import 'package:christian_dating_app/features/auth/presentation/screens/privacy_settings.dart';
import 'package:christian_dating_app/features/auth/presentation/screens/question_screen.dart';
import 'package:christian_dating_app/features/auth/presentation/screens/report_screen.dart';
import 'package:christian_dating_app/features/home/data/model/profile_card_model.dart';
import 'package:christian_dating_app/features/home/presentation/screen/profile_details.dart';
import 'package:christian_dating_app/features/match/presentation/screen/match_profile_details.dart';
import 'package:christian_dating_app/view/auth/auth_chose.dart';
import 'package:christian_dating_app/features/auth/presentation/screens/complete_preference.dart';
import 'package:christian_dating_app/features/auth/presentation/screens/complete_profile.dart';
import 'package:christian_dating_app/features/auth/presentation/screens/enter_code.dart';
import 'package:christian_dating_app/features/auth/presentation/screens/enter_email.dart';
import 'package:christian_dating_app/features/auth/presentation/screens/reset_password.dart';
import 'package:christian_dating_app/features/auth/presentation/screens/sign_in.dart';
import 'package:christian_dating_app/features/auth/presentation/screens/sign_up.dart';
import 'package:christian_dating_app/features/auth/presentation/screens/uoload_photos.dart';
import 'package:christian_dating_app/features/auth/presentation/screens/verify_user.dart';
import 'package:christian_dating_app/features/home_navigator.dart';
import 'package:christian_dating_app/features/home/presentation/screen/notification.dart';
import 'package:christian_dating_app/features/prayer/presentation/screen/create_prayer.dart';
import 'package:christian_dating_app/features/prayer/presentation/screen/prayer_list.dart';
import 'package:christian_dating_app/features/auth/presentation/screens/block_list.dart';
import 'package:christian_dating_app/features/auth/presentation/screens/change_password.dart';
import 'package:christian_dating_app/features/auth/presentation/screens/settings.dart';
import 'package:christian_dating_app/features/auth/presentation/screens/terms_condition.dart';
import 'package:christian_dating_app/features/subscription/subscription.dart';
import 'package:christian_dating_app/features/splash/splash_screen.dart';
import 'package:christian_dating_app/view/welcome_screen.dart';
import 'package:go_router/go_router.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'features/auth/presentation/screens/community_guideline.dart';
import 'features/auth/presentation/screens/edit_profile.dart';
import 'features/auth/presentation/screens/privacy_policy.dart';
import 'features/auth/presentation/screens/upload_profile_photo_screen.dart';

class CustomRouts {
  const CustomRouts._();
  static final String splash = '/';
  static final String welcomeScreen = '/welcome';
  static final String authChose = '/auth-chose';
  static const signUp = '/auth/sign-up';
  static const signUpVerification = '/auth/sign-up-verification';
  static const signIn = '/auth/sign-in';
  static final String forgotPasswordEnterEmail =
      '/auth/forgot-password/enter-email';
  static final String forgotPasswordEnterCode =
      '/auth/forgot-password/enter-code';
  static final String forgotPasswordRestore =
      '/auth/forgot-password/reset-password';
  static const verifyUser = '/auth/verify-user';
  static const question = '/auth/question';
  static const uploadPhotos = '/auth/upload-photos';
  static const completeProfile = '/auth/complete-profile';
  static const completePreference = '/auth/complete-preference';
  static const home = '/home';
  static const profileDetails = '/profileDetails';
  static const createPrayers = '/create-prayers';
  static const prayerList = '/prayer-list';
  static const editProfile = '/edit-profile';
  static const subscription = '/subscription';
  static const settings = '/settings';
  static const blockedList = '/blocked-list';
  static const report = '/report';
  static const changePassword = '/change-password';
  static const notifications = '/notifications';
  static const communityGuideline = '/community-guideline';
  static const privacyPolicy = '/privacy-policy';
  static const termsServices = '/terms-services';
  static const uploadProfilePicture = '/upload-profile-picture';
  static const matchProfileDetails = '/match_profile_details';
  static const mapScreen = '/map_screen';

  static const notificationSettings = '/notification-settings';
  static const privacySettings = '/privacy-settings';
  static const helpAndInformation = '/help-information';
}

final myRoutes = GoRouter(
  initialLocation: CustomRouts.splash,
  routes: [
    GoRoute(
      path: CustomRouts.splash,
      builder: (context, state) {
        return const SplashScreen();
      },
    ),

    GoRoute(
      path: CustomRouts.notificationSettings,
      builder: (context, state) {
        return NotificationsSettingsScreen();
      },
    ),
    GoRoute(
      path: CustomRouts.privacySettings,
      builder: (context, state) {
        return PrivacySettingsScreen();
      },
    ),
    GoRoute(
      path: CustomRouts.helpAndInformation,
      builder: (context, state) {
        return HelpAndInformation();
      },
    ),

    GoRoute(
      path: CustomRouts.uploadProfilePicture,
      builder: (context, state) {
        final existingImage = state.extra as String;
        return UploadProfilePictureScreen(existingImage: existingImage);
      },
    ),

    GoRoute(
      path: CustomRouts.welcomeScreen,
      builder: (context, state) {
        return const WelcomeScreen();
      },
    ),

    GoRoute(
      path: CustomRouts.report,
      builder: (context, state) {
        return const ReportScreen();
      },
    ),

    GoRoute(
      path: CustomRouts.authChose,
      builder: (context, state) {
        return const AuthChoseScreen();
      },
    ),

    GoRoute(
      path: CustomRouts.signUp,
      builder: (context, state) => const SignUpScreen(),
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
        final data = state.extra as Map<String, String>;

        return EnterCode(
          emailAddress: data['emailAddress']!,
          userID: data['userID']!,
        );
      },
    ),

    GoRoute(
      path: CustomRouts.forgotPasswordRestore,
      builder: (context, state) {
        return ResetPassword();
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

    GoRoute(
      path: CustomRouts.home,
      builder: (context, state) {
        return HomeNavigator(selectedPage: 0);
      },
    ),

    GoRoute(
      path: CustomRouts.profileDetails,
      builder: (context, state) {
        final profile = state.extra as ProfileCardModel;
        return ProfileDetails(profile: profile);
      },
    ),

    GoRoute(
      path: CustomRouts.createPrayers,
      builder: (context, state) {
        return CreatePrayer();
      },
    ),

    GoRoute(
      path: CustomRouts.prayerList,
      builder: (context, state) {
        final id = state.extra as int;
        return PrayerList(id: id);
      },
    ),
    GoRoute(
      path: CustomRouts.editProfile,
      builder: (context, state) {
        return EditProfileScreen();
      },
    ),
    GoRoute(
      path: CustomRouts.subscription,
      builder: (context, state) {
        return SubscriptionScreen();
      },
    ),
    GoRoute(
      path: CustomRouts.settings,
      builder: (context, state) {
        return SettingsScreen();
      },
    ),
    GoRoute(
      path: CustomRouts.blockedList,
      builder: (context, state) {
        return BlockListScreen();
      },
    ),
    GoRoute(
      path: CustomRouts.changePassword,
      builder: (context, state) {
        return ChangePasswordScreen();
      },
    ),
    GoRoute(
      path: CustomRouts.notifications,
      builder: (context, state) {
        return NotificationScreen();
      },
    ),

    GoRoute(
      path: CustomRouts.communityGuideline,
      builder: (context, state) {
        return CommunityGuideline();
      },
    ),
    GoRoute(
      path: CustomRouts.privacyPolicy,
      builder: (context, state) {
        return PrivacyPolicyScreen();
      },
    ),
    GoRoute(
      path: CustomRouts.termsServices,
      builder: (context, state) {
        return TermsConditionScreen();
      },
    ),
    GoRoute(
      path: CustomRouts.verifyUser,
      builder: (context, state) {
        return VerifyUserScreen();
      },
    ),
    GoRoute(
      path: CustomRouts.question,
      builder: (context, state) {
        return QuestionScreen();
      },
    ),

    GoRoute(
      path: CustomRouts.matchProfileDetails,
      builder: (context, state) {
        final id = state.extra as int;
        return MatchProfileDetails(id: id);
      },
    ),
  ],
);
