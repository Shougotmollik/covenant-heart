import 'package:cached_network_image/cached_network_image.dart';
import 'package:christian_dating_app/features/auth/presentation/provider/auth_provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:provider/provider.dart';
import '../../../../core/constants/app_colors.dart';
import '../../data/model/match_user_model.dart';

class MatchesListWidget extends StatefulWidget {
  final MatchUser matchUser;
  final void Function() onViewProfile;
  final void Function()? onMessage;
  const MatchesListWidget({super.key, required this.matchUser, required this.onViewProfile, this.onMessage});

  @override
  State<MatchesListWidget> createState() => _MatchesListWidgetState();
}

class _MatchesListWidgetState extends State<MatchesListWidget> {
  @override
  Widget build(BuildContext context) {
    final authProvider = context.watch<AuthProvider>();
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: Container(
        padding: EdgeInsets.all(10.w),
        decoration: BoxDecoration(
          color: Color(0xFFFFFEED),
          borderRadius: BorderRadius.circular(12.r),
          boxShadow: [
            BoxShadow(
              color: Color(0xff242424).withValues(alpha: 0.1),
              blurRadius: 5,
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                authProvider.userModel!.userId == widget.matchUser.sender.id
                    ? ClipRRect(
                        borderRadius: BorderRadius.circular(28.r),
                        child: CachedNetworkImage(
                          imageUrl: widget.matchUser.receiver.photo,
                          width: 56.w,
                          height: 56.w,
                          fit: BoxFit.cover,
                        ),
                      )
                    : ClipRRect(
                        borderRadius: BorderRadius.circular(28.r),
                        child: CachedNetworkImage(
                          imageUrl: widget.matchUser.sender.photo,
                          width: 56.w,
                          height: 56.w,
                          fit: BoxFit.cover,
                        ),
                      ),
                SizedBox(width: 12.w),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        "${authProvider.userModel!.userId == widget.matchUser.sender.id ? widget.matchUser.receiver.fullName : widget.matchUser.sender.fullName}, ${authProvider.userModel!.userId == widget.matchUser.sender.id ? widget.matchUser.receiver.age : widget.matchUser.sender.age}",
                        style: TextStyle(
                          color: AppColors.text,
                          fontSize: 16.sp,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      authProvider.userModel!.showLocation?
                      Text(
                        authProvider.userModel!.userId == widget.matchUser.sender.id
                            ? widget.matchUser.receiver.location
                            : widget.matchUser.sender.location,
                        style: TextStyle(
                          color: AppColors.hintText,
                          fontSize: 12.sp,
                        ),
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                      ):SizedBox.shrink(),
                      SizedBox(height: 6.h),
                      Text(
                        authProvider.userModel!.userId == widget.matchUser.sender.id
                            ? widget.matchUser.receiver.faithAndChurch
                            : widget.matchUser.sender.faithAndChurch,
                        style: TextStyle(
                          color: AppColors.primary,
                          fontSize: 13.sp,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      Text(
                        authProvider.userModel!.userId == widget.matchUser.sender.id
                            ? widget.matchUser.receiver.gender
                            : widget.matchUser.sender.gender,
                        style: TextStyle(
                          color: Colors.black.withValues(alpha: 0.5),
                          fontSize: 13.sp,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
            SizedBox(height: 10.h),
            widget.matchUser.mutualInterests.isNotEmpty?Text(
              'Mutual Interest: ',
              style: TextStyle(color: AppColors.text, fontSize: 12.sp),
            ):SizedBox.shrink(),
            SizedBox(height: 6.h),
            Wrap(
              runSpacing: 12.w,
              spacing: 12.w,
              children: widget.matchUser.mutualInterests.map((item) {
                return Container(
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(12.r),
                    color: AppColors.border.withValues(alpha: 0.3),
                  ),
                  padding: EdgeInsets.symmetric(vertical: 6.w, horizontal: 12.w),
                  child: Text(
                    item,
                    style: TextStyle(
                      color: AppColors.text,
                      fontSize: 10.sp,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                );
              }).toList(),
            ),
            SizedBox(height: 10.h),
            Row(
              children: [
                InkWell(
                  onTap:  widget.onViewProfile,

                  child: Container(
                    width: (1.sw - 40.w - 24.w - 12.w) / 2,
                    padding: EdgeInsets.symmetric(vertical: 8.w),
                    decoration: BoxDecoration(
                      border: Border.all(color: AppColors.border),
                      borderRadius: BorderRadius.circular(6.r),
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        SvgPicture.asset(
                          'assets/icons/eye.svg',
                          width: 20.w,
                          height: 20.w,
                        ),
                        SizedBox(width: 8.w),
                        Text(
                          'View Profile',
                          style: TextStyle(color: AppColors.text, fontSize: 12.sp),
                        ),
                      ],
                    ),
                  ),
                ),
                SizedBox(width: 12.w),

                if(!widget.matchUser.blocked)
                InkWell(
                  onTap: widget.onMessage,
                  child: Container(
                    width: (1.sw - 40.w - 24.w - 12.w) / 2,
                    padding: EdgeInsets.symmetric(vertical: 8.w),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(6.r),
                      color: AppColors.primary,
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        SvgPicture.asset(
                          'assets/icons/bottom_nav/message.svg',
                          width: 20.w,
                          height: 20.w,
                          color: AppColors.white,
                        ),
                        SizedBox(width: 8.w),
                        Text(
                          'Message',
                          style: TextStyle(color: AppColors.white, fontSize: 12.sp),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
