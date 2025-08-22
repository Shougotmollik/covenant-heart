import 'package:cached_network_image/cached_network_image.dart';
import 'package:christian_dating_app/constants/app_colors.dart';
import 'package:christian_dating_app/widgets/primary_app_bar.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class BlockListScreen extends StatefulWidget {
  const BlockListScreen({super.key});

  @override
  State<BlockListScreen> createState() => _BlockListScreenState();
}

class _BlockListScreenState extends State<BlockListScreen> {
  Widget _blockedItem({required String image, required String name}) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(12.w),
      margin: EdgeInsets.only(left: 20.w, right: 20.w, bottom: 20.w),
      decoration: BoxDecoration(
        color: AppColors.containerBg,
        borderRadius: BorderRadius.circular(12.r),
        boxShadow: [
          BoxShadow(
            color: Color(0xff242424).withValues(alpha: 0.1),
            blurRadius: 20.w,
          ),
        ],
      ),
      child: Row(
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(28.r),
            child: CachedNetworkImage(
              imageUrl: image,
              width: 56.w,
              height: 56.w,
            ),
          ),
          SizedBox(width: 12.w),
          Expanded(
            child: Text(
              name,
              style: TextStyle(
                color: AppColors.text,
                fontSize: 16.sp,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
          SizedBox(width: 12.w),
          Container(
            padding: EdgeInsets.all(6.w),
            decoration: BoxDecoration(
              border: Border.all(color: Colors.red[400]!),
              borderRadius: BorderRadius.circular(6.r),
            ),
            child: Text(
              'Unblock',
              style: TextStyle(
                color: Colors.red[400],
                fontSize: 12.sp,
                fontWeight: FontWeight.w600,
              ),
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
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SafeArea(
                child: PrimaryAppBar(
                  title: 'Blocked List',
                  padding: EdgeInsets.only(
                    left: 20.w,
                    right: 20.w,
                    top: 12.w,
                    bottom: 18.w,
                  ),
                ),
              ),
              _blockedItem(
                image: 'https://i.pravatar.cc/150?img=33',
                name: 'Jhon Snow',
              ),
              _blockedItem(
                image: 'https://i.pravatar.cc/150?img=33',
                name: 'Jhon Snow',
              ),
              _blockedItem(
                image: 'https://i.pravatar.cc/150?img=33',
                name: 'Jhon Snow',
              ),
            ],
          ),
        ),
      ),
    );
  }
}
