import 'dart:async';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:christian_dating_app/core/constants/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';
import '../../../auth/presentation/provider/auth_provider.dart';
import '../../data/model/profile_card_model.dart';

class SwipeCard extends StatefulWidget {
  final ProfileCardModel profileCardModel;
  final void Function()? onLiked;
  final void Function()? onDisLicked;
  final void Function()? onUserTapped;

  SwipeCard({
    super.key,
    required this.profileCardModel,
    this.onLiked,
    this.onDisLicked,
    this.onUserTapped,
  });

  @override
  State<SwipeCard> createState() => _SwipeCardState();
}

class _SwipeCardState extends State<SwipeCard> {
  late PageController _pageController;
  int _currentIndex = 0;
  Timer? _timer;

  @override
  void initState() {
    super.initState();
    _pageController = PageController(initialPage: _currentIndex);
  }

  @override
  void dispose() {
    _timer?.cancel();
    _pageController.dispose();
    super.dispose();
  }

  void _handleTap(TapUpDetails details, BuildContext context) {
    final box = context.findRenderObject() as RenderBox;
    final localPos = box.globalToLocal(details.globalPosition);
    final width = box.size.width;

    setState(() {
      if (localPos.dx < width / 2) {
        if (_currentIndex > 0) {
          _currentIndex--;
          _pageController.previousPage(
            duration: Duration(milliseconds: 300),
            curve: Curves.easeInOut,
          );
        }
      } else {
        if (_currentIndex < widget.profileCardModel.images.length - 1) {
          _currentIndex++;
          _pageController.nextPage(
            duration: Duration(milliseconds: 300),
            curve: Curves.easeInOut,
          );
        }
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final authProvider = context.watch<AuthProvider>();

    return GestureDetector(
      onTapUp: (details) => _handleTap(details, context),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(12.r),
        child: Stack(
          children: [
            PageView.builder(
              physics: NeverScrollableScrollPhysics(),
              controller: _pageController,
              itemCount: widget.profileCardModel.images.length,
              onPageChanged: (index) => setState(() {
                _currentIndex = index;
              }),
              itemBuilder: (_, index) {
                return CachedNetworkImage(
                  imageUrl: widget.profileCardModel.images[index].url,
                  fit: BoxFit.cover,
                  width: double.infinity,
                  height: double.infinity,
                  placeholder: (context, child) {
                    return Container(
                      width: double.infinity,
                      height: double.infinity,
                      color: Color.fromRGBO(51, 51, 51, 1),
                      child: Center(child: CircularProgressIndicator()),
                    );
                  },
                );
              },
            ),

            // Progress indicators
            Positioned(
              top: 0,
              left: 0,
              right: 0,
              child: Padding(
                padding: const EdgeInsets.all(8.0),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: List.generate(
                    widget.profileCardModel.images.length,
                    (index) => Expanded(
                      child: Container(
                        height: 4,
                        margin: EdgeInsets.symmetric(horizontal: 2),
                        decoration: BoxDecoration(
                          color: index <= _currentIndex
                              ? AppColors.primary
                              : Colors.white.withValues(alpha: 0.4),
                          borderRadius: BorderRadius.circular(2),
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ),

            // Bottom info area
            Align(
              alignment: Alignment.bottomCenter,
              child: Container(
                height: 225.h,
                width: double.infinity,
                decoration: BoxDecoration(
                  color: Colors.black.withValues(alpha: 0.65),
                  borderRadius: BorderRadius.only(
                    topLeft: Radius.circular(12),
                    topRight: Radius.circular(12),
                  ),
                ),
                padding: EdgeInsets.all(8.w),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  spacing: 4.h,
                  children: [
                    Row(
                      children: [
                        GestureDetector(
                          onTap: widget.onUserTapped,
                          child: Text(
                            "${widget.profileCardModel.fullName}",
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                        SizedBox(width: 12.h),
                        widget.profileCardModel.dateReadyMode
                            ? Container(
                                decoration: BoxDecoration(
                                  color: AppColors.surface,
                                  borderRadius: BorderRadius.circular(8.r),
                                ),
                                padding: EdgeInsets.all(4.w),
                                child: Text(
                                  "Date Ready",
                                  style: TextStyle(
                                    color: AppColors.primary,
                                    fontSize: 12,
                                    fontWeight: FontWeight.w400,
                                  ),
                                ),
                              )
                            : SizedBox.shrink(),
                      ],
                    ),
                    Container(
                      width: widget.profileCardModel.isVerified == true
                          ? 85.w
                          : 100.w,
                      padding: EdgeInsets.symmetric(
                        vertical: 4.h,
                        horizontal: 8.w,
                      ),
                      decoration: BoxDecoration(
                        border: Border.all(
                          color: widget.profileCardModel.isVerified == true
                              ? Colors.green
                              : Colors.red,
                        ),
                        borderRadius: BorderRadius.circular(8.r),
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Image.asset(
                            widget.profileCardModel.isVerified == true
                                ? 'assets/icons/verified.png'
                                : 'assets/icons/unverified.png',
                            width: 14.w,
                            height: 14.w,
                            fit: BoxFit.cover,
                          ),
                          SizedBox(width: 4.w),
                          Text(
                            widget.profileCardModel.isVerified == true
                                ? 'Verified'
                                : "Unverified",
                            style: TextStyle(
                              color: widget.profileCardModel.isVerified == true
                                  ? Colors.green
                                  : Colors.red,
                              fontSize: 12.sp,
                              fontWeight: FontWeight.w400,
                            ),
                          ),
                        ],
                      ),
                    ),

                    // widget.profileCardModel.isVerified == true
                    //     ? Container(
                    //         padding: EdgeInsets.symmetric(
                    //             horizontal: 8.w, vertical: 4.h),
                    //         decoration: BoxDecoration(
                    //           border: Border.all(
                    //             color:
                    //                 widget.profileCardModel.isVerified == true
                    //                 ? Colors.green
                    //                 : Colors.red,
                    //           ),
                    //           borderRadius: BorderRadius.circular(8.r),
                    //         ),
                    //         child: Text(
                    //           widget.profileCardModel.isVerified == true
                    //               ? "Verified"
                    //               : "Unverified",
                    //           style: TextStyle(
                    //             color:
                    //                 widget.profileCardModel.isVerified == true
                    //                 ? Colors.green
                    //                 : Colors.red,

                    //             fontSize: 12,
                    //           ),
                    //         ),
                    //       )
                    //     : SizedBox.shrink(),
                    Row(
                      children: [
                        if (authProvider.userModel!.showAge) ...[
                          Text(
                            "${widget.profileCardModel.age}",
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 12.sp,
                              fontWeight: FontWeight.w400,
                            ),
                          ),
                          SizedBox(width: 6),
                          Text(
                            ",",
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 12,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                          SizedBox(width: 6),
                          Text(
                            widget.profileCardModel.gender,
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 12,
                              fontWeight: FontWeight.w400,
                            ),
                          ),
                        ],
                      ],
                    ),

                    // Location (optional)
                    authProvider.userModel!.showLocation
                        ? Text(
                            "${widget.profileCardModel.location}",
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 12,
                              fontWeight: FontWeight.w400,
                            ),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          )
                        : SizedBox.shrink(),

                    // Faith
                    Text(
                      "${widget.profileCardModel.faithLevel} ${widget.profileCardModel.faithAndChurch}",
                      style: TextStyle(
                        color: AppColors.primary,
                        fontSize: 12,
                        fontWeight: FontWeight.w400,
                      ),
                    ),

                    // Hobbies
                    Row(
                      spacing: 10,
                      children: [
                        ...widget.profileCardModel.hobbies.map(
                          (text) => Container(
                            padding: EdgeInsets.all(5),
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(12),
                              border: Border.all(color: Colors.grey),
                            ),
                            child: Text(
                              text,
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 10,
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),

                    // Buttons (Dislike / Like)
                    Row(
                      spacing: 20,
                      children: [
                        Expanded(
                          child: ElevatedButton(
                            onPressed: widget.onDisLicked,
                            child: Icon(
                              Icons.close,
                              color: AppColors.primary,
                              size: 20.sp,
                            ),
                            style: ElevatedButton.styleFrom(
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(12),
                              ),
                            ),
                          ),
                        ),
                        Expanded(
                          child: ElevatedButton(
                            onPressed: widget.onLiked,
                            child: Icon(
                              Icons.favorite,
                              color: AppColors.primary,
                              size: 20.sp,
                            ),
                            style: ElevatedButton.styleFrom(
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(12),
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
