import 'dart:io';
import 'dart:typed_data';
import 'package:christian_dating_app/features/auth/presentation/provider/auth_provider.dart';
import 'package:go_router/go_router.dart';
import 'package:image_picker/image_picker.dart';
import 'package:path_provider/path_provider.dart';
import 'package:provider/provider.dart';
import '../../../../core/constants/app_colors.dart';
import 'package:christian_dating_app/routes.dart';
import 'package:christian_dating_app/widgets/primary_app_bar.dart';
import 'package:christian_dating_app/widgets/primary_button.dart';
import 'package:flutter/material.dart';
import 'package:dotted_border/dotted_border.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:christian_dating_app/utils.dart' as utils;
import 'package:flutter_svg/svg.dart';

class UploadPhotosScreen extends StatefulWidget {
  const UploadPhotosScreen({super.key});

  @override
  State<UploadPhotosScreen> createState() => _UploadPhotosScreenState();
}

class _UploadPhotosScreenState extends State<UploadPhotosScreen> {
  Widget _imageWidget(int index, AuthProvider authProvider) {
    return Stack(
      alignment: Alignment.topRight,
      children: [
        ClipRRect(
          borderRadius: BorderRadius.circular(10.r),
          child: Image.file(
            authProvider.imageList[index]!,
            width: double.infinity,
            height: double.infinity,
            fit: BoxFit.cover,
          ),
        ),
        GestureDetector(
          onTap: () {
            authProvider.clearImageAt(index);
          },
          child: Container(
            width: 20.w,
            height: 20.w,
            margin: EdgeInsets.only(top: 6.w, right: 6.w),
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: AppColors.surface,
            ),
            child: Center(
              child: Icon(
                Icons.close_rounded,
                size: 16.w,
                color: AppColors.text,
              ),
            ),
          ),
        ),
      ],
    );
  }

  Future<File> saveImageToTemp(Uint8List bytes) async {
    // Get temp directory
    final tempDir = await getTemporaryDirectory();

    // Create a unique file name
    final file = File(
      '${tempDir.path}/image_${DateTime.now().millisecondsSinceEpoch}.png',
    );

    // Write the bytes
    await file.writeAsBytes(bytes);

    return file;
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
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              PrimaryAppBar(title: 'Upload Photos'),
              SizedBox(height: 36.h),
              Text(
                'Upload Photos',
                style: TextStyle(
                  color: AppColors.text,
                  fontSize: 24.sp,
                  fontWeight: FontWeight.w500,
                ),
              ),
              SizedBox(height: 12.h),
              Text(
                'Your photo is the first thing others will notice - let\'s help you shine while keeping it real.',
                style: TextStyle(color: AppColors.hintText, fontSize: 14.sp),
                textAlign: TextAlign.center,
              ),
              SizedBox(height: 36.h),
              Wrap(
                spacing: 18.w,
                runSpacing: 18.w,
                children: authProvider.imageList.asMap().entries.map((entry) {
                  final index = entry.key;
                  final item = entry.value;

                  return GestureDetector(
                    onTap: () async {
                      final image = await utils.pickSingleImage(
                        context: context,
                        source: ImageSource.gallery,
                      );

                      if (image == null) return;

                      final newFile = await saveImageToTemp(image);
                      authProvider.setImageAt(index, newFile);
                    },
                    behavior: HitTestBehavior.translucent,
                    child: DottedBorder(
                      options: RoundedRectDottedBorderOptions(
                        radius: Radius.circular(10.r),
                        color: AppColors.primary.withValues(alpha: 0.5),
                        strokeWidth: 1,
                        dashPattern: [6, 3], // [dash length, gap length]
                        borderPadding: EdgeInsets.zero,
                        padding: EdgeInsets.zero,
                      ),
                      child: Container(
                        width: (1.sw - 40.w - 36.w) / 3,
                        height: (1.sw - 40.w - 36.w) / 3,
                        child: item == null
                            ? Center(
                                child: SvgPicture.asset(
                                  'assets/icons/image_pick.svg',
                                  width: 28.w,
                                  height: 28.w,
                                ),
                              )
                            : _imageWidget(index, authProvider),
                      ),
                    ),
                  );
                }).toList(),
              ),
              SizedBox(height: 96.h),
              PrimaryButton(
                text: 'Save & Continue',
                onTap: () {
                  if (authProvider.imageList.any((file) => file != null)) {
                    context.push(CustomRouts.completeProfile);
                  } else {
                    utils.showCustomToast(
                      text: 'Please upload at least one photo',
                    );
                  }
                },
              ),
              SizedBox(height: 84.h),
            ],
          ),
        ),
      ),
    );
  }
}
