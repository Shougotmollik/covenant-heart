import 'package:christian_dating_app/constants/app_colors.dart';
import 'package:christian_dating_app/routes.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'dart:math' as math;

import 'package:flutter_svg/svg.dart';

class ConversationScreen extends StatefulWidget {
  final String name;
  final String imageUrl;

  const ConversationScreen({
    super.key,
    required this.name,
    required this.imageUrl,
  });

  @override
  State<ConversationScreen> createState() => _ConversationScreenState();
}

class _ConversationScreenState extends State<ConversationScreen> {
  final List<Map<String, dynamic>> messages = [
    {
      'text':
          'Hi Jake, how are you? I saw on the app that we’ve crossed paths several times this week.',
      'isMe': false,
      'time': DateTime.now().subtract(const Duration(minutes: 15)),
    },
    {
      'text': 'Hi! How are you? We’ve crossed paths several times this week.',
      'isMe': true,
      'time': DateTime.now().subtract(const Duration(minutes: 14)),
    },
  ];

  final TextEditingController _controller = TextEditingController();
  final FocusNode _focusNode = FocusNode();

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _focusNode.requestFocus();
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    _focusNode.dispose();
    super.dispose();
  }

  void _sendMessage() {
    if (_controller.text.trim().isEmpty) return;

    setState(() {
      messages.add({
        'text': _controller.text.trim(),
        'isMe': true,
        'time': DateTime.now(),
      });
    });

    _controller.clear();
    _focusNode.requestFocus();
  }

  void _showOptionsDialog() {
    showDialog(
      context: context,
      builder: (context) {
        return Dialog(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16.r),
          ),
          elevation: 8,
          backgroundColor: Theme.of(context).colorScheme.surface,
          insetPadding: EdgeInsets.symmetric(horizontal: 24.w, vertical: 24.h),
          child: Container(
            padding: EdgeInsets.symmetric(vertical: 8.h),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Container(
                  padding: EdgeInsets.symmetric(
                    vertical: 6.h,
                    horizontal: 10.w,
                  ),
                ),
                ListTile(
                  leading: Icon(Icons.person, size: 24.sp),
                  contentPadding: EdgeInsets.symmetric(
                    horizontal: 20.w,
                    vertical: 4.h,
                  ),
                  title: Text(
                    'View Profile',
                    style: TextStyle(fontSize: 16.sp),
                  ),
                  onTap: () {
                    Navigator.pop(context);
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text('View Profile clicked')),
                    );
                  },
                ),
                ListTile(
                  leading: Icon(Icons.block, size: 24.sp),
                  contentPadding: EdgeInsets.symmetric(
                    horizontal: 20.w,
                    vertical: 4.h,
                  ),
                  title: Text('Block', style: TextStyle(fontSize: 16.sp)),
                  onTap: () {
                    Navigator.pop(context);
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text('Block clicked')),
                    );
                  },
                ),
                ListTile(
                  leading: Icon(Icons.delete, size: 24.sp, color: Colors.red),
                  contentPadding: EdgeInsets.symmetric(
                    horizontal: 20.w,
                    vertical: 4.h,
                  ),
                  title: Text(
                    'Delete',
                    style: TextStyle(fontSize: 16.sp, color: Colors.red),
                  ),
                  onTap: () {
                    Navigator.pop(context);
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text('Delete clicked')),
                    );
                  },
                ),
                SizedBox(height: 8.h),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _header() {
    return SafeArea(
      bottom: false,
      child: Row(
        children: [
          GestureDetector(
            onTap: () {
              myRoutes.pop();
            },
            child: Icon(Icons.arrow_back_ios_rounded, size: 20.w),
          ),
          SizedBox(width: 12.w),
          Container(
            padding: EdgeInsets.all(2.r),
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: AppColors.primary,
            ),
            child: Container(
              padding: EdgeInsets.all(3.r),
              decoration: const BoxDecoration(
                color: Colors.white,
                shape: BoxShape.circle,
              ),
              child: CircleAvatar(
                backgroundImage: NetworkImage(widget.imageUrl),
                radius: 19.r,
              ),
            ),
          ),
          SizedBox(width: 10.w),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  widget.name,
                  style: TextStyle(
                    color: AppColors.text,
                    fontSize: 14.sp,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                Row(
                  children: [
                    Container(
                      width: 8.r,
                      height: 8.r,
                      decoration: const BoxDecoration(
                        color: Colors.green,
                        shape: BoxShape.circle,
                      ),
                    ),
                    SizedBox(width: 4.w),
                    Text(
                      "Online",
                      style: TextStyle(fontSize: 12.sp, color: Colors.black54),
                    ),
                  ],
                ),
              ],
            ),
          ),
          Icon(Icons.more_vert_rounded, size: 24.w, color: AppColors.hintText),
        ],
      ),
    );
  }

  Widget _messageBox() {
    return Padding(
      padding: EdgeInsets.only(top: 6.h),
      child: SafeArea(
        top: false,
        child: Row(
          children: [
            Expanded(
              child: Container(
                width: double.infinity,
                height: 48.h,
                decoration: BoxDecoration(
                  border: Border.all(color: AppColors.border),
                  borderRadius: BorderRadius.circular(6.r),
                ),
                child: Row(
                  children: [
                    Expanded(
                      child: TextField(
                        controller: _controller,
                        focusNode: _focusNode,
                        decoration: InputDecoration(
                          isDense: true,
                          hintText: 'message...',
                          hintStyle: TextStyle(
                            color: AppColors.border,
                            fontSize: 14.sp,
                            fontWeight: FontWeight.w400,
                          ),
                          contentPadding: EdgeInsets.symmetric(
                            horizontal: 12.w,
                          ),
                          border: InputBorder.none,
                          errorBorder: InputBorder.none,
                          disabledBorder: InputBorder.none,
                          enabledBorder: InputBorder.none,
                        ),
                      ),
                    ),
                    SizedBox(width: 12.w),
                    SvgPicture.asset(
                      'assets/icons/sent.svg',
                      width: 24.w,
                      height: 24.w,
                    ),
                    SizedBox(width: 12.w),
                  ],
                ),
              ),
            ),
            SizedBox(width: 12.w),
            SvgPicture.asset(
              'assets/icons/options.svg',
              width: 24.w,
              height: 24.w,
            ),
          ],
        ),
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
        padding: EdgeInsets.symmetric(horizontal: 20.w),
        child: Column(
          children: [
            _header(),
            Expanded(
              child: Container(
                child: SingleChildScrollView(
                  child: Column(
                    children: [
                      SizedBox(height: 36.h),
                      ...messages.map((msg) {
                        return Align(
                          alignment: msg['isMe']
                              ? Alignment.centerRight
                              : Alignment.centerLeft,
                          child: Column(
                            crossAxisAlignment: msg['isMe']
                                ? CrossAxisAlignment.end
                                : CrossAxisAlignment.start,
                            children: [
                              Container(
                                constraints: BoxConstraints(
                                  maxWidth:
                                      MediaQuery.of(context).size.width * 0.65,
                                ),
                                margin: EdgeInsets.symmetric(vertical: 6.h),
                                padding: EdgeInsets.symmetric(
                                  horizontal: 12.w,
                                  vertical: 10.h,
                                ),
                                decoration: BoxDecoration(
                                  color: msg['isMe']
                                      ? Color(0xffFFFFFF)
                                      : Color(0xffFDDDBA),
                                  borderRadius: BorderRadius.circular(15.r),
                                ),
                                child: Text(
                                  msg['text'],
                                  style: TextStyle(
                                    fontSize: 14.sp,
                                    color: AppColors.text,
                                    height: 1.6,
                                  ),
                                ),
                              ),
                              Text(
                                "${msg['time'].hour.toString().padLeft(2, '0')}:${msg['time'].minute.toString().padLeft(2, '0')}",
                                style: TextStyle(
                                  fontSize: 12.sp,
                                  color: AppColors.hintText,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                            ],
                          ),
                        );
                      }).toList(),
                    ],
                  ),
                ),
              ),
            ),
            _messageBox(),
          ],
        ),
      ),
    );
  }
}
