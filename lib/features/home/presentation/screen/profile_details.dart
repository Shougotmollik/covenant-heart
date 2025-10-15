import 'package:christian_dating_app/features/home/presentation/widgets/user_details_card.dart';
import '../../../../core/constants/app_colors.dart';
import 'package:christian_dating_app/widgets/primary_app_bar.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../data/model/profile_card_model.dart';

class ProfileDetails extends StatefulWidget {
  final ProfileCardModel profile;
  const ProfileDetails({super.key, required this.profile});

  @override
  State<ProfileDetails> createState() => _ProfileDetailsState();
}

class _ProfileDetailsState extends State<ProfileDetails> {

  Widget _lifeStyleWidget({required String name, required String value}) {
    return Container(
      margin: EdgeInsets.only(bottom: 6.h),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            name,
            style: TextStyle(
              color: AppColors.hintText,
              fontSize: 14.sp,
              height: 1.6,
            ),
          ),
          Text(
            value,
            style: TextStyle(
              color: AppColors.hintText,
              fontSize: 14.sp,
              height: 1.6,
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        width: double.infinity,
        height: double.infinity,
        color: AppColors.surface,
        padding: EdgeInsets.symmetric(horizontal: 20.w),
        child: SingleChildScrollView(
          child: Column(
            children: [
              PrimaryAppBar(title: widget.profile.fullName ,titleAlign: TextAlign.center,),
              SizedBox(
                height: MediaQuery.sizeOf(context).height*0.7,
                child: UserDetailsCard(
                  profileCardModel: widget.profile,
                ),
              ),
              SizedBox(height: 24.h),
              Container(
                width: 1.sw - 40.w,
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
                    Text(
                      'About Me',
                      style: TextStyle(
                        color: AppColors.text,
                        fontSize: 16.sp,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    SizedBox(height: 12.h),
                    Text(
                     widget.profile.bio,
                      style: TextStyle(
                        color: AppColors.hintText,
                        fontSize: 14.sp,
                        height: 1.6,
                      ),
                    ),
                  ],
                ),
              ),
              SizedBox(height: 24.h),
              Container(
                width: 1.sw - 40.w,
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
                    Text(
                      'Basic Information',
                      style: TextStyle(
                        color: AppColors.text,
                        fontSize: 16.sp,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    SizedBox(height: 12.h),
                    _lifeStyleWidget(name: 'Gender', value: widget.profile.gender),
                    _lifeStyleWidget(name: 'Height', value: "${widget.profile.feet}' ${widget.profile.inch}\""),
                    _lifeStyleWidget(name: 'Kids', value: widget.profile.kids),
                  ],
                ),
              ),
              SizedBox(height: 24.h),
              Container(
                width: 1.sw - 40.w,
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
                    Text(
                      'Faith & Lifestyle',
                      style: TextStyle(
                        color: AppColors.text,
                        fontSize: 16.sp,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    SizedBox(height: 12.h),
                    _lifeStyleWidget(name: 'Smoking', value: widget.profile.smokingChoice),
                    _lifeStyleWidget(name: 'Drinking', value: widget.profile.drinkingChoice),
                    _lifeStyleWidget(name: 'Faith Level', value: widget.profile.faithLevel),
                    _lifeStyleWidget(name: 'Fashion', value: widget.profile.fashionStyle),
                  ],
                ),
              ),
              SizedBox(height: 24.h),
            ],
          ),
        ),
      ),
    );
  }
}
