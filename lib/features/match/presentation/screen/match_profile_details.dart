import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';

import '../../../../core/constants/app_colors.dart';
import '../../../../utils.dart' as utils;
import '../../../../widgets/primary_app_bar.dart';
import '../../../home/presentation/widgets/user_details_card.dart';
import '../provider/match_provider.dart';

class MatchProfileDetails extends StatefulWidget {
  final int id;
  const MatchProfileDetails({super.key, required this.id});

  @override
  State<MatchProfileDetails> createState() => _MatchProfileDetailsState();
}

class _MatchProfileDetailsState extends State<MatchProfileDetails> {


  @override
  void initState() {
     WidgetsBinding.instance.addPostFrameCallback((timeStamp) {
       final matchProvider = context.read<MatchProvider>();
        matchProvider.clearMatchProfileDetails();
       matchProvider.getMatchProfileDetails(widget.id);
     },);
    super.initState();
  }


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
    final matchProvider = context.watch<MatchProvider>();

    if(matchProvider.matchProfileDetailsError.isNotEmpty){
      return Scaffold(appBar: AppBar(
        backgroundColor: AppColors.surface,
      ),body: Center(child: Text(matchProvider.matchProfileDetailsError)),backgroundColor: AppColors.surface,);
    }
    if(matchProvider.matchProfileDetailsLoading ){
      return Scaffold(
        appBar: AppBar(
        backgroundColor: AppColors.surface,
        ),body: Center(child: CircularProgressIndicator(),),backgroundColor: AppColors.surface,);
    }

    if( matchProvider.matchProfileDetails!=null){
      return Scaffold(
        body: Container(
          width: double.infinity,
          height: double.infinity,
          color: AppColors.surface,
          padding: EdgeInsets.symmetric(horizontal: 20.w),
          child: SingleChildScrollView(
            child: Column(
              children: [
                PrimaryAppBar(title:matchProvider.matchProfileDetails!.fullName ,titleAlign: TextAlign.center,),

                SizedBox(
                  height: MediaQuery.sizeOf(context).height*0.7,
                  child: UserDetailsCard(
                    profileCardModel: matchProvider.matchProfileDetails!,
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
                        matchProvider.matchProfileDetails!.bio,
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
                      _lifeStyleWidget(name: 'Gender', value: matchProvider.matchProfileDetails!.gender),
                      _lifeStyleWidget(name: 'Height', value: "${matchProvider.matchProfileDetails!.feet}' ${matchProvider.matchProfileDetails!.inch}\""),
                      _lifeStyleWidget(name: 'Kids', value: matchProvider.matchProfileDetails!.kids),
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
                      _lifeStyleWidget(name: 'Smoking', value: matchProvider.matchProfileDetails!.smokingChoice),
                      _lifeStyleWidget(name: 'Drinking', value: matchProvider.matchProfileDetails!.drinkingChoice),
                      _lifeStyleWidget(name: 'Faith Level', value: matchProvider.matchProfileDetails!.faithLevel),
                      _lifeStyleWidget(name: 'Fashion', value: matchProvider.matchProfileDetails!.fashionStyle),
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
    return SizedBox();


  }
}
