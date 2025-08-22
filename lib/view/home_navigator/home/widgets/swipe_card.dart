import 'dart:async';
import 'dart:math';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:christian_dating_app/constants/app_colors.dart';
import 'package:christian_dating_app/model/person.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';

class SwipeCard extends StatefulWidget {
  final double width;
  final Person person;
  final void Function()? onLiked;
  final void Function()? onDisLicked;
  final void Function()? onUserTapped;
  final bool showUserIcon;

  const SwipeCard({
    super.key,
    required this.width,
    required this.person,
    this.showUserIcon = true,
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
        if (_currentIndex < widget.person.images.length - 1) {
          _currentIndex++;
          _pageController.nextPage(
            duration: Duration(milliseconds: 300),
            curve: Curves.easeInOut,
          );
        }
      }
    });
  }

  Widget _imageCarousel() {
    return PageView.builder(
      physics: NeverScrollableScrollPhysics(),
      controller: _pageController,
      itemCount: widget.person.images.length,
      onPageChanged: (index) => setState(() {
        _currentIndex = index;
      }),
      itemBuilder: (_, index) {
        return CachedNetworkImage(
          imageUrl: widget.person.images[index],
          fit: BoxFit.cover,
          key: ValueKey(widget.person.images[index]),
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
    );
  }

  Widget _carouselSlider() {
    return Padding(
      padding: EdgeInsets.all(18.w),
      child: AnimatedSmoothIndicator(
        activeIndex: _currentIndex,
        count: widget.person.images.length,
        onDotClicked: (index) {
          _pageController.animateToPage(
            index,
            duration: Duration(milliseconds: 300),
            curve: Curves.easeInOut,
          );

          setState(() {
            _currentIndex = index;
          });
        },
        effect: ScrollingDotsEffect(
          activeDotColor: AppColors.primary,
          dotColor: Colors.grey[300]!,
          dotHeight: 4.w,
          spacing: 8.w,
          activeDotScale: 1.0000001,
          dotWidth:
              (widget.width - 36.w - (8.w * widget.person.images.length - 1)) /
              widget.person.images.length,
        ),
      ),
    );
  }

  Widget _darkBg() {
    return IgnorePointer(
      child: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.bottomCenter,
            end: Alignment.topCenter,
            colors: [
              Color(0xff181818),
              Color(0xff181818).withOpacity(0.2),
              Colors.transparent,
            ],
          ),
        ),
      ),
    );
  }

  Widget _actionButtons() {
    return Align(
      alignment: Alignment(1, 0.5),
      child: Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.only(
            topLeft: Radius.circular(12.r),
            bottomLeft: Radius.circular(12.r),
          ),
          color: Color(0xff242424).withValues(alpha: 0.4),
        ),
        padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 18.w),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            if (widget.showUserIcon)
              GestureDetector(
                onTap: widget.onUserTapped,
                child: SvgPicture.asset(
                  'assets/icons/user.svg',
                  width: 28.w,
                  color: Colors.white,
                ),
              ),
            if (widget.showUserIcon) SizedBox(height: 12.h),
            GestureDetector(
              onTap: widget.onDisLicked,
              child: SvgPicture.asset('assets/icons/cancel.svg', width: 28.w),
            ),
            SizedBox(height: 12.h),
            GestureDetector(
              onTap: widget.onLiked,
              child: SvgPicture.asset(
                'assets/icons/heart_filled.svg',
                width: 36.w,
              ),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTapUp: (details) => _handleTap(details, context),
      child: Container(
        width: 1.sw,
        height: double.infinity,
        decoration: BoxDecoration(borderRadius: BorderRadius.circular(8.r)),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(8.r),
          child: Stack(
            children: [
              _imageCarousel(),
              _carouselSlider(),
              _darkBg(),
              _actionButtons(),
            ],
          ),
        ),
      ),
    );
  }
}
