import 'package:christian_dating_app/features/auth/presentation/provider/auth_provider.dart';
import 'package:flutter_html/flutter_html.dart';
import 'package:provider/provider.dart';

import '../../../../core/constants/app_colors.dart';
import 'package:christian_dating_app/widgets/primary_app_bar.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class CommunityGuideline extends StatefulWidget {
  const CommunityGuideline({super.key});

  @override
  State<CommunityGuideline> createState() => _CommunityGuidelineState();
}

class _CommunityGuidelineState extends State<CommunityGuideline> {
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
              PrimaryAppBar(title: 'Community Guidelines'),
              authProvider.siteSettingsLoading
                  ? Center(child: CircularProgressIndicator())
                  : authProvider.siteSettingsErrorMessage.isNotEmpty
                  ? Center(child: Text(authProvider.siteSettingsErrorMessage))
                  : authProvider.siteResponse != null
                  ? Html(data: authProvider.siteResponse!.communityGuideline)
                  : SizedBox(),

              // _normalText(
              //   'At Covenant Hearts Dating, we believe in building connections that honor God, uplift others, and create safe spaces for genuine relationships. By joining our community, you agree to live out these values as you seek love with purpose',
              // ),
              // SizedBox(height: 28.h),
              // _header('1. Be Honest and Genuine'),
              // SizedBox(height: 12.h),
              // _bulletPoints('Use your real name, age, and photos'),
              // SizedBox(height: 6.h),
              // _bulletPoints(
              //   'No fake profiles, impersonations, or misleading details',
              // ),
              // SizedBox(height: 6.h),
              // _bulletPoints(
              //   'Share information truthfully about your faith, lifestyle, and intentions',
              // ),
              // SizedBox(height: 28.h),
              // _header('2. Show Respect and Kindness'),
              // SizedBox(height: 12.h),
              // _bulletPoints(
              //   'Treat every member with dignity, patience, and compassion.',
              // ),
              // SizedBox(height: 6.h),
              // _bulletPoints(
              //   'No harassment, bullying, hate speech, or judgmental comments.',
              // ),
              // SizedBox(height: 6.h),
              // _bulletPoints(
              //   'If someone isn’t interested, kindly respect their choice.',
              // ),
              // SizedBox(height: 28.h),
              // _header('3. Keep It God-Centered'),
              // SizedBox(height: 12.h),
              // _bulletPoints(
              //   'Approach dating with sincerity, integrity, and purity of heart.',
              // ),
              // SizedBox(height: 6.h),
              // _bulletPoints(
              //   'Avoid indecent, inappropriate, or offensive content.',
              // ),
              // SizedBox(height: 6.h),
              // _bulletPoints(
              //   'Remember: this space is for Christ-centered connections, not casual hookups.',
              // ),
              // SizedBox(height: 28.h),
              // _header('3. Keep It God-Centered'),
              // SizedBox(height: 12.h),
              // _bulletPoints(
              //   'Approach dating with sincerity, integrity, and purity of heart.',
              // ),
              // SizedBox(height: 6.h),
              // _bulletPoints(
              //   'Avoid indecent, inappropriate, or offensive content.',
              // ),
              // SizedBox(height: 6.h),
              // _bulletPoints(
              //   'Remember: this space is for Christ-centered connections, not casual hookups.',
              // ),
              // SizedBox(height: 28.h),
              // _header('4. Protect Yourself and Others'),
              // SizedBox(height: 12.h),
              // _bulletPoints(
              //   'Never share financial details, passwords, or personal security information',
              // ),
              // SizedBox(height: 6.h),
              // _bulletPoints(
              //   'Report suspicious behavior, scammers, or inappropriate content immediately.',
              // ),
              // SizedBox(height: 6.h),
              // _bulletPoints(
              //   'Our team will review reports and take action where needed',
              // ),
              // SizedBox(height: 28.h),
              // _header('5. Build with Purpose'),
              // SizedBox(height: 12.h),
              // _bulletPoints(
              //   ' Covenant Hearts Dating is for those seeking meaningful, marriage-minded relationships',
              // ),
              // SizedBox(height: 6.h),
              // _bulletPoints(
              //   'Be intentional in your interactions—pray, listen, and build connections that could lead to covenant love.',
              // ),
              // SizedBox(height: 28.h),
              // _header('Our Promise'),
              // SizedBox(height: 12.h),
              // _normalText(
              //   'We’re committed to providing a safe, welcoming, and God-honoring space for your journey to love.',
              // ),
              // SizedBox(height: 28.h),
              // _header('Your Role'),
              // SizedBox(height: 12.h),
              // _normalText(
              //   'Uphold these guidelines, and together, we can make Covenant Hearts Dating a place where hearts truly meet in covenant, not convenience',
              // ),
              // SizedBox(height: 72.h),
            ],
          ),
        ),
      ),
    );
  }
}
