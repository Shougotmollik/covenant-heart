import 'dart:io';
import 'dart:ui' as ui;
import 'package:christian_dating_app/constants/app_colors.dart';
import 'package:christian_dating_app/routes.dart';
import 'package:christian_dating_app/widgets/primary_app_bar.dart';
import 'package:christian_dating_app/widgets/primary_button.dart';
import 'package:dotted_border/dotted_border.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:flutter_webrtc/flutter_webrtc.dart';
import 'package:path_provider/path_provider.dart';

final GlobalKey _renderKey = GlobalKey();

class VerifyUserScreen extends StatefulWidget {
  const VerifyUserScreen({super.key});

  @override
  State<VerifyUserScreen> createState() => _VerifyUserScreenState();
}

class _VerifyUserScreenState extends State<VerifyUserScreen> {
  MediaStream? _localStream;
  final _localRenderer = RTCVideoRenderer();

  List<MediaDeviceInfo>? _mediaDevicesList;

  @override
  void initState() {
    super.initState();

    navigator.mediaDevices.ondevicechange = (event) async {
      print('++++++ ondevicechange ++++++');
      _mediaDevicesList = await navigator.mediaDevices.enumerateDevices();
    };
  }

  bool _inCalling = false;

  // Platform messages are asynchronous, so we initialize in an async method.
  void _makeCall() async {
    initRenderers();

    final mediaConstraints = <String, dynamic>{
      'audio': false,
      'video': {
        'mandatory': {
          'minWidth': '640',
          'minHeight': '480',
          'minFrameRate': '30',
        },
        'facingMode': 'user',
        'optional': [],
      },
    };

    try {
      var stream = await navigator.mediaDevices.getUserMedia(mediaConstraints);
      _mediaDevicesList = await navigator.mediaDevices.enumerateDevices();
      _localStream = stream;
      _localRenderer.srcObject = _localStream;
    } catch (e) {
      print(e.toString());
    }
    if (!mounted) return;

    setState(() {
      _inCalling = true;
    });
  }

  void _hangUp() async {
    try {
      if (kIsWeb) {
        _localStream?.getTracks().forEach((track) => track.stop());
      }
      await _localStream?.dispose();
      _localRenderer.srcObject = null;
      setState(() {
        _inCalling = false;
      });
    } catch (e) {
      print(e.toString());
    }
  }

  void initRenderers() async {
    await _localRenderer.initialize();
  }

  // Future<File?> captureFrame() async {
  //   try {
  //     _localRenderer.value.

  //     RenderRepaintBoundary boundary =
  //         _renderKey.currentContext!.findRenderObject()
  //             as RenderRepaintBoundary;
  //     ui.Image image = await boundary.toImage(pixelRatio: 3.0);
  //     ByteData? byteData = await image.toByteData(
  //       format: ui.ImageByteFormat.png,
  //     );
  //     final Uint8List pngBytes = byteData!.buffer.asUint8List();

  //     final directory = await getTemporaryDirectory();
  //     final filePath =
  //         '${directory.path}/frame_${DateTime.now().millisecondsSinceEpoch}.png';
  //     final file = File(filePath);
  //     await file.writeAsBytes(pngBytes);
  //     return file;
  //   } catch (e) {
  //     print("Error capturing frame: $e");
  //     return null;
  //   }
  // }

  Widget _myVideoContainer() {
    return ClipRRect(
      borderRadius: BorderRadius.circular(164.r),
      child: RTCVideoView(
        _localRenderer,
        mirror: true,
        objectFit: RTCVideoViewObjectFit.RTCVideoViewObjectFitCover,
        placeholderBuilder: (context) {
          return Container(
            width: double.infinity,
            height: double.infinity,
            color: Theme.of(context).colorScheme.secondary,
            child: Center(
              child: Container(
                width: 48,
                height: 48,
                decoration: BoxDecoration(
                  color: AppColors.surface.withValues(alpha: .5),
                  shape: BoxShape.circle,
                ),
                child: Center(
                  child: Icon(
                    Icons.video_camera_front_rounded,
                    size: 24,
                    color: Colors.white,
                  ),
                ),
              ),
            ),
          );
        },
      ),
    );
  }

  Uint8List? _selectedImageData;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        width: double.infinity,
        height: double.infinity,
        color: AppColors.surface,
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              PrimaryAppBar(
                title: 'Verify your identity',
                padding: EdgeInsets.symmetric(horizontal: 20.w),
              ),
              SizedBox(height: 36.h),
              Container(
                width: double.infinity,
                margin: EdgeInsets.symmetric(horizontal: 20.w),
                padding: EdgeInsets.all(20.w),
                decoration: BoxDecoration(
                  color: AppColors.containerBg,
                  borderRadius: BorderRadius.circular(18.r),
                  boxShadow: [
                    BoxShadow(
                      color: Color(0xff242424).withValues(alpha: 0.1),
                      blurRadius: 20.w,
                    ),
                  ],
                ),
                child: Column(
                  children: [
                    Text(
                      'Take a selfie to verify your profile and help us build a community of trust.',
                      style: TextStyle(
                        color: AppColors.primary,
                        fontSize: 16.sp,
                        fontWeight: FontWeight.w500,
                        height: 1.5,
                      ),
                      textAlign: TextAlign.center,
                    ),
                    SizedBox(height: 24.h),
                    DottedBorder(
                      options: CircularDottedBorderOptions(
                        color: AppColors.primary.withValues(alpha: 0.5),
                        strokeWidth: 1,
                        dashPattern: [6, 3],
                        borderPadding: EdgeInsets.zero,
                        padding: EdgeInsets.zero,
                      ),
                      child: Container(
                        width: 164.w,
                        height: 164.w,
                        decoration: BoxDecoration(
                          color: AppColors.deselected.withValues(alpha: 0.2),
                          shape: BoxShape.circle,
                        ),
                        child: _inCalling
                            ? _myVideoContainer()
                            : _selectedImageData != null
                            ? ClipRRect(
                                borderRadius: BorderRadius.circular(154.r),
                                child: Image.memory(
                                  _selectedImageData!,
                                  width: double.infinity,
                                  height: double.infinity,
                                ),
                              )
                            : Center(
                                child: SvgPicture.asset(
                                  'assets/icons/camera.svg',
                                  width: 56.w,
                                  height: 56.w,
                                  color: AppColors.primary,
                                ),
                              ),
                      ),
                    ),
                    SizedBox(height: 36.h),
                    Text(
                      'No hats or sunglasses, make sure that your face is clearly visible',
                      style: TextStyle(
                        color: AppColors.hintText,
                        fontSize: 16.sp,
                        fontWeight: FontWeight.w500,
                        height: 1.5,
                      ),
                      textAlign: TextAlign.center,
                    ),
                    SizedBox(height: 24.h),
                    PrimaryButton(
                      text: _inCalling ? 'Capture' : 'Start Camera',
                      onTap: () async {
                        if (_inCalling) {
                          // final image = await captureFrame();
                          // if (image != null) return;
                          // final imageData = await image!.readAsBytes();
                          // setState(() {
                          //   _selectedImageData = imageData;
                          // });
                          _hangUp();
                        } else {
                          _makeCall();
                        }
                      },
                      leading: SvgPicture.asset(
                        'assets/icons/camera.svg',
                        width: 24.w,
                        height: 24.w,
                        color: AppColors.white,
                      ),
                    ),
                    SizedBox(height: 12.h),
                    PrimaryButton(
                      text: 'Continue',
                      onTap: () {
                        myRoutes.push(CustomRouts.uploadPhotos);
                      },
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
