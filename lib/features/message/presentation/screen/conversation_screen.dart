import 'dart:developer';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:christian_dating_app/features/auth/presentation/provider/auth_provider.dart';
import 'package:christian_dating_app/features/message/presentation/provider/message_provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import '../../../../core/constants/app_colors.dart';
import 'package:intl/intl.dart';

import '../widgets/script_bottom_sheet.dart';

class ConversationScreen extends StatefulWidget {
  final String name;
  final String imageUrl;
  final String inboxID;
  final int id;

  const ConversationScreen({
    super.key,
    required this.name,
    required this.imageUrl,
    required this.inboxID,
    required this.id,
  });

  @override
  State<ConversationScreen> createState() => _ConversationScreenState();
}

class _ConversationScreenState extends State<ConversationScreen> {
  final TextEditingController _controller = TextEditingController();
  int? userID;

  @override
  void initState() {
    super.initState();
    final messageProvider = context.read<MessageProvider>();
    userID = context.read<AuthProvider>().userModel!.userId;
    WidgetsBinding.instance.addPostFrameCallback((_) {
      messageProvider.clearMessages();
      messageProvider.retrieveMessages(widget.inboxID);
    });
  }

  String formatChatTimestamp(DateTime dateTime) {
    final now = DateTime.now();
    final difference = now.difference(dateTime);

    if (difference.inDays == 0 && dateTime.day == now.day) {
      return DateFormat('h:mm a').format(dateTime);
    } else if (difference.inDays == 1) {
      return "Yesterday, ${DateFormat('h:mm a').format(dateTime)}";
    } else if (difference.inDays < 7) {
      return DateFormat('EEE, h:mm a').format(dateTime);
    } else {
      return DateFormat('MMM d, h:mm a').format(dateTime);
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  Widget _header(MessageProvider messageProvider) {
    return SafeArea(
      bottom: false,
      child: Row(
        children: [
          GestureDetector(
            onTap: () {
              messageProvider.leaveChat(widget.inboxID);
              context.pop();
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
                backgroundImage: CachedNetworkImageProvider(widget.imageUrl),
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
        ],
      ),
    );
  }

  Widget _messageBox(BuildContext context) {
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
                    InkWell(
                      onTap: () {
                        if (_controller.text.trim().isEmpty) return;
                        context.read<MessageProvider>().sendMessage(
                          _controller.text.trim(),
                          widget.id,
                          "Text",
                        );
                        _controller.clear();
                      },
                      child: SvgPicture.asset(
                        'assets/icons/sent.svg',
                        width: 24.w,
                        height: 24.w,
                      ),
                    ),
                    SizedBox(width: 12.w),
                  ],
                ),
              ),
            ),
            SizedBox(width: 12.w),
            InkWell(
              onTap: () {
                showModalBottomSheet(
                  // isDismissible: false,
                  // enableDrag: false,
                  isScrollControlled: true,
                  context: context,
                  backgroundColor: AppColors.surface,
                  shape: const RoundedRectangleBorder(
                    borderRadius: BorderRadius.vertical(
                      top: Radius.circular(20),
                    ),
                  ),
                  elevation: 5,
                  builder: (context) {
                    return ScriptBottomSheet(id: widget.id,);
                  },
                );
              },
              child: SvgPicture.asset(
                'assets/icons/options.svg',
                width: 24.w,
                height: 24.w,
              ),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final messageProvider = context.watch<MessageProvider>();
    return Scaffold(
      backgroundColor: AppColors.surface,
      body: Builder(
        builder: (BuildContext newContext) {
          return Container(
            width: double.infinity,
            height: double.infinity,
            color: AppColors.surface,
            padding: EdgeInsets.symmetric(horizontal: 20.w),
            child: Column(
              children: [
                _header(messageProvider),
                Expanded(
                  child: messageProvider.messageLoading
                      ? const Center(child: CircularProgressIndicator())
                      : messageProvider.messageError.isNotEmpty
                      ? Center(child: Text(messageProvider.messageError))
                      : messageProvider.messages.isEmpty
                      ? const Center(child: Text("No messages yet. Say hi!"))
                      : ListView.builder(
                          reverse: true,
                          padding: EdgeInsets.zero,
                          itemCount: messageProvider.messages.length,
                          itemBuilder: (context, index) {
                            final msg = messageProvider.messages[index];
                            return Align(
                              alignment: msg.sender.id == userID
                                  ? Alignment.centerRight
                                  : Alignment.centerLeft,
                              child: ConstrainedBox(
                                constraints: BoxConstraints(
                                  maxWidth:
                                      MediaQuery.of(context).size.width * 0.6,
                                ),
                                child: Container(
                                  margin: EdgeInsets.symmetric(vertical: 6.h),
                                  padding: EdgeInsets.symmetric(
                                    horizontal: 12.w,
                                    vertical: 10.h,
                                  ),
                                  decoration: BoxDecoration(
                                    color: msg.sender.id == userID
                                        ? Colors.white.withValues(alpha: 0.5)
                                        : const Color(
                                            0xFFFDDDBA,
                                          ).withValues(alpha: 0.5),
                                    borderRadius: BorderRadius.circular(15),
                                  ),
                                  child: Column(
                                    crossAxisAlignment: msg.sender.id == userID
                                        ? CrossAxisAlignment.end
                                        : CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        msg.text,
                                        style: TextStyle(
                                          fontSize: 16.sp,
                                          color: const Color(0xFF181818),
                                        ),
                                      ),
                                      SizedBox(height: 4.h),
                                      Row(
                                        mainAxisSize: MainAxisSize.min,
                                        children: [
                                          Text(
                                            formatChatTimestamp(msg.timestamp),
                                            style: TextStyle(
                                              fontSize: 10.sp,
                                              color: const Color(0xFF181818),
                                            ),
                                          ),
                                        ],
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            );
                          },
                        ),
                ),
                _messageBox(newContext),
              ],
            ),
          );
        },
      ),
    );
  }
}
