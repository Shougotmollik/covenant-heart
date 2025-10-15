import 'package:christian_dating_app/widgets/primary_app_bar.dart';
import 'package:flutter/material.dart';
import 'package:flutter_html/flutter_html.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart' hide Provider;
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';
import '../../../../core/constants/app_colors.dart';
import '../provider/auth_provider.dart';

class PrivacyPolicyScreen extends StatefulWidget {
  const PrivacyPolicyScreen({super.key});

  @override
  State<PrivacyPolicyScreen> createState() => _PrivacyPolicyScreenState();
}

class _PrivacyPolicyScreenState extends State<PrivacyPolicyScreen> {
  Widget _normalText(String text) {
    return Text(
      text,
      style: TextStyle(color: AppColors.text, fontSize: 14.sp, height: 1.6),
    );
  }

  Widget _header(String text) {
    return Text(
      text,
      style: TextStyle(
        color: AppColors.text,
        fontSize: 16.sp,
        fontWeight: FontWeight.w600,
        height: 1.6,
      ),
    );
  }

  Widget _bulletPoints(String text) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.start,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          width: 6.w,
          height: 6.w,
          margin: EdgeInsets.only(right: 6.w, top: 8.h),
          decoration: BoxDecoration(
            color: AppColors.text,
            shape: BoxShape.circle,
          ),
        ),
        Expanded(
          child: Text(
            text,
            style: TextStyle(
              color: AppColors.text,
              fontSize: 14.sp,
              height: 1.6,
            ),
          ),
        ),
      ],
    );
  }


  @override
  void initState() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      Provider.of<AuthProvider>(context, listen: false).getSiteSettings();
    });
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    final authProvider = context.watch<AuthProvider>();
    return Scaffold(
      body: Container(
        width: double.infinity,
        height: double.infinity,
        color: AppColors.surface,
        padding: EdgeInsets.symmetric(horizontal: 20.w),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              PrimaryAppBar(title: 'Privacy Policy'),
              authProvider.siteSettingsLoading
                  ? Center(child: CircularProgressIndicator())
                  : authProvider.siteSettingsErrorMessage.isNotEmpty
                  ? Center(child: Text(authProvider.siteSettingsErrorMessage))
                  : authProvider.siteResponse != null
                  ? Html(data: authProvider.siteResponse!.privacyPolicy)
                  : SizedBox(),

              // _normalText(
              //   "Covenant Hearts Dating ('Company', 'we', 'our', 'us') values your privacy and is committed to protecting your personal data. This Privacy Policy explains how we collect, use, and protect information about you when you use our application ('App').",
              // ),
              // SizedBox(height: 28.h),
              // _header('1. Information We Collect'),
              // SizedBox(height: 12.h),
              // _normalText(
              //   'We may collect the following types of personal and non-personal information:',
              // ),
              // SizedBox(height: 6.h),
              // _bulletPoints(
              //   'Account Information: Name, email, age, gender, and profile details you provide.',
              // ),
              // SizedBox(height: 6.h),
              // _bulletPoints(
              //   'Verification Data: Photos, identification, and authentication details.',
              // ),
              // SizedBox(height: 6.h),
              // _bulletPoints(
              //   'Usage Data: Interactions within the app, preferences, and settings.',
              // ),
              // SizedBox(height: 6.h),
              // _bulletPoints(
              //   'Device Information: IP address, browser type, operating system, and device identifiers.',
              // ),
              // SizedBox(height: 28.h),
              // _header('2. How We Use Your Information'),
              // SizedBox(height: 12.h),
              // _normalText(
              //   'We use your information to provide, personalize, and improve the App, including:',
              // ),
              // SizedBox(height: 6.h),
              // _bulletPoints('To create and manage your account.'),
              // SizedBox(height: 6.h),
              // _bulletPoints('To match you with compatible users.'),
              // SizedBox(height: 6.h),
              // _bulletPoints('To send notifications and updates.'),
              // SizedBox(height: 6.h),
              // _bulletPoints('To monitor and maintain safety within the App.'),
              // SizedBox(height: 6.h),
              // _bulletPoints('To comply with legal obligations.'),
              // SizedBox(height: 28.h),
              // _header('3. Sharing of Information'),
              // SizedBox(height: 12.h),
              // _normalText(
              //   'We do not sell your personal data. We may share information only in the following cases:',
              // ),
              // SizedBox(height: 6.h),
              // _bulletPoints(
              //   'With service providers that assist in operating the App.',
              // ),
              // SizedBox(height: 6.h),
              // _bulletPoints(
              //   'If required by law, regulation, or legal process.',
              // ),
              // SizedBox(height: 6.h),
              // _bulletPoints(
              //   'To protect the safety and rights of our users and the Company.',
              // ),
              // SizedBox(height: 28.h),
              // _header('4. Data Security'),
              // SizedBox(height: 12.h),
              // _normalText(
              //   'We implement reasonable technical and organizational safeguards to protect your data against unauthorized access, disclosure, alteration, or destruction.',
              // ),
              // SizedBox(height: 28.h),
              // _header('5. Data Retention'),
              // SizedBox(height: 12.h),
              // _normalText(
              //   'We retain your personal information only for as long as necessary to fulfill the purposes outlined in this Privacy Policy or as required by law.',
              // ),
              // SizedBox(height: 28.h),
              // _header('6. Your Rights'),
              // SizedBox(height: 12.h),
              // _normalText(
              //   'You may have the right to access, update, or delete your personal data. To exercise these rights, please contact us at support@covenant-hearts.com.',
              // ),
              // SizedBox(height: 28.h),
              // _header('7. Children’s Privacy'),
              // SizedBox(height: 12.h),
              // _normalText(
              //   'The App is not intended for individuals under the age of 18. We do not knowingly collect personal data from children',
              // ),
              // SizedBox(height: 28.h),
              // _header('8. Changes to This Privacy Policy'),
              // SizedBox(height: 12.h),
              // _normalText(
              //   'We may update this Privacy Policy periodically. Updates will be effective once posted within the App. Continued use of the App indicates your acceptance of these changes.',
              // ),
              // SizedBox(height: 28.h),
              // _header('9. Contact Us'),
              // SizedBox(height: 12.h),
              // _normalText(
              //   'If you have any questions about this Privacy Policy, please contact us at: support@covenant-hearts.com',
              // ),
              // SizedBox(height: 72.h),
            ],
          ),
        ),
      ),
    );
  }
}
