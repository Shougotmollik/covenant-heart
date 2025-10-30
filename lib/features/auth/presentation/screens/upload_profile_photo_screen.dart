import 'dart:developer';
import 'dart:typed_data';
import 'package:christian_dating_app/core/constants/app_colors.dart';
import 'package:christian_dating_app/features/auth/presentation/provider/auth_provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:image_picker/image_picker.dart';
import 'package:provider/provider.dart';
import '../../../../utils.dart' as utils;
import '../../../../widgets/primary_button.dart';



class UploadProfilePictureScreen extends StatefulWidget {

  final String existingImage;

  const UploadProfilePictureScreen({super.key, required this.existingImage});

  @override
  State<UploadProfilePictureScreen> createState() => _UploadProfilePictureScreenState();
}

class _UploadProfilePictureScreenState extends State<UploadProfilePictureScreen> {
  Uint8List? _image;

  ImagePicker _picker = ImagePicker();

  void _onImagePicked() async {
    // Uint8List? img = await utils.pickSingleImage(
    //   context: context,
    //   source: source,
    //   crop: true,
    // );

    XFile? img= await _picker.pickImage(source: ImageSource.gallery);

    if (img != null) {
      await img.readAsBytes().then((value) {
        setState(() {
          _image = value;
        });
      });

    }
  }

  void _handleNext() async {
    if (_image == null) {
      utils.showCustomToast(text: "Please Select Photo",toastType: utils.ToastTypesInfo(utils.ToastTypes.error));
      return;
    }
    final authProvider = context.read<AuthProvider>();
    await authProvider.uploadImage(_image!).then((value) {
      if (authProvider.uploadImageErrorMessage.isNotEmpty) {
        if (mounted) {
          utils.showCustomToast(text: authProvider.uploadImageErrorMessage,toastType: utils.ToastTypesInfo(utils.ToastTypes.error));
        }
      } else if (authProvider.uploadImageSuccess.isNotEmpty) {
        if (mounted) {
          utils.showCustomToast(text: "Photo uploaded Successfully",toastType: utils.ToastTypesInfo(utils.ToastTypes.success));
          context.pop();
        }
      }
    });
  }

  @override
  Widget build(BuildContext context) {

    final authProvider=context.watch<AuthProvider>();

    return Scaffold(
      backgroundColor: AppColors.surface,
      appBar: AppBar(
        backgroundColor: AppColors.surface,
        centerTitle: true,
        title: Text(
          "Add Photo",
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),

      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Container(
              width: 200.w,
              height: 200.w,
              decoration: BoxDecoration(
                color: Colors.grey[200],
                shape: BoxShape.circle,
              ),

              child: Stack(
                clipBehavior: Clip.none,
                children: [
                  _image != null
                      ? ClipOval(
                    child: Image.memory(
                      _image!,
                      fit: BoxFit.cover,
                      width: double.infinity,
                      height: double.infinity,
                    ),
                  )
                      :
                  widget.existingImage.isNotEmpty? ClipOval(
                    child: Image.network(
                      widget.existingImage,
                      fit: BoxFit.cover,
                      width: double.infinity,
                      height: double.infinity,
                    ),
                  ):


                  ClipRRect(
                    borderRadius: BorderRadius.circular(10.r),
                    child: Center(
                      child: Icon(
                        Icons.person,
                        size: 48.sp,
                        color: Colors.grey,
                      ),
                    ),
                  ),
                  Positioned(
                    bottom: 20.w,
                    right: 16.w,
                    child: GestureDetector(
                      onTap: () {
                       _onImagePicked();
                      },
                      child: Container(
                        width: 28.w,
                        height: 28.w,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: AppColors.primary,
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black26,
                              blurRadius: 4,
                              offset: Offset(0, 2),
                            ),
                          ],
                        ),
                        child: Icon(
                           Icons.add,
                          color: Colors.white,
                          size: 20.w,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),

            SizedBox(height: 16.h),

            PrimaryButton(
              text: 'Upload',
              onTap:_handleNext,
              loading: authProvider.uploadImageLoading,
            ),

          ],
        ),
      ),
    );
  }
}
