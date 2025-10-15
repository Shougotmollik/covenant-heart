import 'package:christian_dating_app/widgets/primary_app_bar.dart';
import 'package:flutter/material.dart';
import 'package:flutter_html/flutter_html.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';

import '../../../../core/constants/app_colors.dart';
import '../provider/auth_provider.dart';

class TermsConditionScreen extends StatefulWidget {
  const TermsConditionScreen({super.key});

  @override
  State<TermsConditionScreen> createState() => _PrivacyPolicyScreenState();
}

class _PrivacyPolicyScreenState extends State<TermsConditionScreen> {
  @override
  void initState() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      Provider.of<AuthProvider>(context, listen: false).getSiteSettings();
    });
    super.initState();
  }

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
  Widget build(BuildContext context) {
    final authProvider = Provider.of<AuthProvider>(context);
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
              PrimaryAppBar(title: 'Terms & Conditions'),
              authProvider.siteSettingsLoading
                  ? Center(child: CircularProgressIndicator())
                  : authProvider.siteSettingsErrorMessage.isNotEmpty
                  ? Center(child: Text(authProvider.siteSettingsErrorMessage))
                  : authProvider.siteResponse != null
                  ? Html(data: authProvider.siteResponse!.termsAndConditions)
                  : SizedBox(),
              // SizedBox(height: 24.h),
              // _normalText(
              //   "At Covenant Hearts Dating, we believe dating should be intentional, respectful, and God-centered. Our platform is designed to help Christians find lasting love and marriage through Christ-centered connections. By joining our community, you agree to honor one another in love, approach dating with sincerity, and commit to maintaining an atmosphere of integrity and respect.",
              // ),
              // SizedBox(height: 28.h),
              // _header('1. Acceptance of Terms'),
              // SizedBox(height: 12.h),
              // _normalText(
              //   'By accessing or using Covenant Hearts Dating, you agree to be bound by these Terms of Use and our Privacy Policy. If you do not agree, please discontinue use of the platform.',
              // ),
              // SizedBox(height: 28.h),
              // _header('2. Eligibility'),
              // SizedBox(height: 12.h),
              // _normalText(
              //   'You must be at least 21 years old to use this app. By creating an account, you confirm that you meet this requirement and that the information you provide is truthful and accurate.',
              // ),
              // SizedBox(height: 28.h),
              // _header('3. Account Responsibility'),
              // SizedBox(height: 12.h),
              // _normalText(
              //   'You are responsible for maintaining the confidentiality of your login credentials and for all activity under your account. You agree not to share your account or use another person’s account without permission.',
              // ),
              // SizedBox(height: 28.h),
              // _header('4. Code of Conduct'),
              // SizedBox(height: 12.h),
              // _normalText(
              //   'Users agree to conduct themselves with honesty, respect, and decency. This includes refraining from harassment, dishonesty, explicit content, or any actions that contradict biblical values. Covenant Hearts Dating reserves the right to suspend or remove accounts that violate this standard.',
              // ),
              // SizedBox(height: 28.h),
              // _header('5. Content Ownership'),
              // SizedBox(height: 12.h),
              // _normalText(
              //   'You retain ownership of the content you post but grant Covenant Hearts Dating a license to display and use such content for purposes of operating the platform. Content that is harmful, misleading, or violates others’ rights is prohibited.',
              // ),
              // SizedBox(height: 28.h),
              // _header('6. Safety and Verification'),
              // SizedBox(height: 12.h),
              // _normalText(
              //   'While we provide verification tools to reduce scams and catfishing, Covenant Hearts Dating does not guarantee the behavior of users. Exercise caution when communicating with others, and report suspicious activity immediately.',
              // ),
              // SizedBox(height: 28.h),
              // _header('7. Termination'),
              // SizedBox(height: 12.h),
              // _normalText(
              //   'We may suspend or terminate your account at our discretion if you violate these Terms or engage in behavior that compromises the integrity of our community.',
              // ),
              // SizedBox(height: 28.h),
              // _header('8. Limitation of Liability'),
              // SizedBox(height: 12.h),
              // _normalText(
              //   'Covenant Hearts Dating is not responsible for damages or losses arising from your use of the app. We provide the platform “as is” without warranties of any kind.',
              // ),
              // SizedBox(height: 28.h),
              // _header('9. Changes to Terms'),
              // SizedBox(height: 12.h),
              // _normalText(
              //   'We may update these Terms periodically. Continued use of the app after changes are posted constitutes acceptance of the revised Terms.',
              // ),
              // SizedBox(height: 28.h),
              // _header('10. Contact Information'),
              // SizedBox(height: 12.h),
              // _normalText(
              //   'For questions, concerns, or support, you may contact us at: support@covenant-hearts.com',
              // ),
              // SizedBox(height: 56.h),
            ],
          ),
        ),
      ),
    );
  }
}
