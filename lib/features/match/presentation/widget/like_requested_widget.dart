
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';import 'package:flutter_svg/svg.dart';
import 'package:provider/provider.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../auth/presentation/provider/auth_provider.dart';
import '../../data/model/like_request_user_model.dart';

class LikeRequestedWidget extends StatefulWidget {
  final LikeRequestUser likeRequestUser;
  final void Function() onViewProfile;
  final void Function() onRequestAccepted;

  const LikeRequestedWidget({super.key, required this.likeRequestUser, required this.onViewProfile, required this.onRequestAccepted});

  @override
  State<LikeRequestedWidget> createState() => _LikeRequestedWidgetState();
}

class _LikeRequestedWidgetState extends State<LikeRequestedWidget> {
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
                authProvider.userModel!.userId == widget.likeRequestUser.sender.id
                    ? ClipRRect(
                  borderRadius: BorderRadius.circular(28.r),
                  child: CachedNetworkImage(
                    imageUrl: widget.likeRequestUser.receiver.photo,
                    width: 56.w,
                    height: 56.w,
                    fit: BoxFit.cover,
                  ),
                )
                    : ClipRRect(
                  borderRadius: BorderRadius.circular(28.r),
                  child: CachedNetworkImage(
                    imageUrl: widget.likeRequestUser.sender.photo,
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
                        "${authProvider.userModel!.userId == widget.likeRequestUser.sender.id ? widget.likeRequestUser.receiver.fullName : widget.likeRequestUser.sender.fullName}, ${authProvider.userModel!.userId == widget.likeRequestUser.sender.id ? widget.likeRequestUser.receiver.age : widget.likeRequestUser.sender.age}",
                        style: TextStyle(
                          color: AppColors.text,
                          fontSize: 16.sp,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      authProvider.userModel!.showLocation?
                      Text(
                        authProvider.userModel!.userId == widget.likeRequestUser.sender.id
                            ? widget.likeRequestUser.receiver.location
                            : widget.likeRequestUser.sender.location,
                        style: TextStyle(
                          color: AppColors.hintText,
                          fontSize: 12.sp,
                        ),
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                      ):SizedBox.shrink(),
                      SizedBox(height: 6.h),
                      Text(
                        authProvider.userModel!.userId == widget.likeRequestUser.sender.id
                            ? widget.likeRequestUser.receiver.faithAndChurch
                            : widget.likeRequestUser.sender.faithAndChurch,
                        style: TextStyle(
                          color: AppColors.primary,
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
            Text(
              'Mutual Interest:',
              style: TextStyle(color: AppColors.text, fontSize: 12.sp),
            ),
            SizedBox(height: 6.h),
            Wrap(
              runSpacing: 12.w,
              spacing: 12.w,
              children: widget.likeRequestUser.mutualInterests.map((item) {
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
                InkWell(
                  onTap:  widget.onRequestAccepted,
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
                          'assets/icons/heart.svg',
                          width: 20.w,
                          height: 20.w,
                          color: Colors.red,
                        ),
                        SizedBox(width: 8.w),
                        Text(
                          'Match',
                          style: TextStyle(color: AppColors.text, fontSize: 12.sp),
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