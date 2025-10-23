
import 'dart:io';
import 'dart:typed_data';

import 'package:dotted_border/dotted_border.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:image_picker/image_picker.dart';
import 'package:provider/provider.dart';

import '../../../../core/constants/app_colors.dart';
import '../../../../utils.dart' as utils;
import '../../../../widgets/input_field_v_two.dart';
import '../../../../widgets/primary_app_bar.dart';
import '../../../../widgets/primary_button.dart';
import '../provider/auth_provider.dart';

class ReportScreen extends StatefulWidget {
  const ReportScreen({super.key});

  @override
  State<ReportScreen> createState() => _ReportScreenState();
}

class _ReportScreenState extends State<ReportScreen> {
  TextEditingController reportDetails = TextEditingController();
  List<File> _image=[];


  void _onImagePicked() async {
    final ImagePicker picker = ImagePicker();

    List<XFile>? img = await picker.pickMultiImage(limit: 3);
    if(img.length<=3){
      setState(() {
        _image.addAll(
          img.map((xFile) => File(xFile.path)).toList(),
        );
      });
    }else{

      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text("Maximum 3 images can be selected")));
    }
    }


  Widget _imageWidget(int index) {
    return Stack(
      alignment: Alignment.topRight,
      children: [
        ClipRRect(
          borderRadius: BorderRadius.circular(10.r),
          child: Image.file(
            _image[index],
            width: double.infinity,
            height: double.infinity,
            fit: BoxFit.cover,
          ),
        ),
        GestureDetector(
          onTap: () {
            setState(() {
              _image.removeAt(index);
            });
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


  @override
  Widget build(BuildContext context) {
    final authProvider=  context.watch<AuthProvider>();
    return Scaffold(
      backgroundColor: AppColors.surface,
      body: SingleChildScrollView(
        child: Column(
          children: [
            PrimaryAppBar(
              title: 'Submit Report',
              padding: EdgeInsets.only(
                left: 20.w,
                right: 20.w,
                top: 12.h,
                bottom: 18.h,
              ),
            ),
        
            Padding(
              padding: const EdgeInsets.all(20.0),
              child: Column(
                spacing: 20,
                children: [
                  InputFieldVTwo(
                    hintText: 'Please provide report details..',
                    title: 'Report Details',
                    controller: reportDetails,
                    minLines: 4,
                    maxLines: 4,
                  ),
        
                  DottedBorder(
                    options: RoundedRectDottedBorderOptions(
                      radius: Radius.circular(10.r),
                      color: Colors.grey,
                      strokeWidth: 1,
                      dashPattern: [6, 3],
                      borderPadding: EdgeInsets.zero,
                      padding: EdgeInsets.all(20),
                    ),
                    child: _image.isEmpty? SizedBox(
                      width: double.infinity,
                      height: 150.h,
                      child: Column(
                        spacing: 5,
                        mainAxisAlignment: MainAxisAlignment.center,
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          Icon(
                            Icons.camera_alt_outlined,
                            color: AppColors.primary,
                            size: 30,
                          ),
                          Text(
                            "Attach images to you report",
                            style: TextStyle(fontSize: 16),
                          ),
        
                          ElevatedButton(
                            onPressed: ()async {
                              _onImagePicked();
        
                            },
                            child: Text(
                              "Upload",
                              style: TextStyle(color: Colors.white),
                            ),
                            style: ElevatedButton.styleFrom(
                              backgroundColor: AppColors.primary,
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(10.r),
                              ),
                              elevation: 0
                            ),
                          ),
        
                        ],
                      ),
                    ):
        
                    SizedBox(
                      width: double.infinity,
                      height: 150.h,
                      child: SingleChildScrollView(
                        scrollDirection: Axis.horizontal,
                        child: Row(
                          children: [
                               ..._image. asMap().entries.map((entry) {
                                final index = entry.key;
                                return Container(
                                  width: 100.w,
                                  height: 100.w,
                                  margin: EdgeInsets.only(right: 10.w),
                                  child: _imageWidget(index),
                                );
                              }),
                          ],
                        ),
                      ),
                    )
                    ,
        
        
                  ),
                  PrimaryButton(
                    text: 'Submit Report',
                    onTap: ()async {
                      if( reportDetails.text.isEmpty){
                        ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text("Please provide report details")));
                        return;
                      }else if(_image.isEmpty){
                        ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text("Please attach at least one image")));
                        return;
                      }else{
                        final authProviders=  context.read<AuthProvider>();
                        authProviders.submitReport(
                          _image, reportDetails.text,

                        ).then((_) {
                          if (authProvider.SubmitReportErrorMessage.isNotEmpty) {
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(content: Text(authProvider.SubmitReportErrorMessage)),
                            );
                          } else {
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(content: Text(authProvider.SubmitReportSuccessMessage)),
                            );
                            Navigator.pop(context);
                          }
                        });

                      }
                    },
                    loading:  authProvider.SubmitReportLoading,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
