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
          Column(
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
          Spacer(),

          PopupMenuButton(
            itemBuilder:
                (context) => [
              PopupMenuItem(value: 1, child: Text("View Profile")),

                PopupMenuItem(value: 2, child: Text("Block")),
            ],
            onSelected: (value) {
              if(value==1){
              //  Navigator.push(context, MaterialPageRoute(builder: (context) => ViewProfile(userId: widget.chatListModel.chatUser.userId),));
              }

              if(value==2){
                // showDialog(
                //   context: context,
                //   builder: (context) {
                //     return StatefulBuilder(
                //         builder: (context,setState) {
                //           final ChatProvider chatProviders = context.watch<ChatProvider>();
                //           return AlertDialog(
                //             backgroundColor: Colors.white,
                //             shape: RoundedRectangleBorder(
                //               borderRadius: BorderRadius.circular(15),
                //             ),
                //             title: Column(
                //               mainAxisSize: MainAxisSize.min,
                //               children: [
                //                 Text(
                //                   "Block",
                //                   textAlign: TextAlign.center,
                //                   style: TextStyle(
                //                     fontSize: 20,
                //                     fontWeight: FontWeight.w500,
                //                   ),
                //                 ),
                //                 const SizedBox(height: 8),
                //                 Divider(height: 1, color: Colors.grey.shade300),
                //               ],
                //             ),
                //             content:
                //             chatProviders.isBlockLoading ||chatProviders.isUnBlockLoading ?SizedBox(
                //               height: 30,
                //               child: Center(child: CircularProgressIndicator(),),
                //             ):
                //
                //             Text(
                //               "Are you sure you want to ${widget.chatListModel.blocked? "Unblock":"Block"}?",
                //               textAlign: TextAlign.center,
                //               style: TextStyle(
                //                 fontSize: 18,
                //                 fontWeight: FontWeight.w400,
                //               ),
                //             ),
                //             actionsAlignment: MainAxisAlignment.spaceEvenly,
                //             actions: [
                //               Row(
                //                 mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                //                 children: [
                //                   TextButton(
                //                     onPressed: () => Navigator.of(context).pop(),
                //                     child: Container(
                //                       height: 48.h,
                //                       width: 100.w,
                //                       padding: const EdgeInsets.all(
                //                         1.5,
                //                       ), // border thickness
                //                       decoration: BoxDecoration(
                //                         borderRadius: BorderRadius.circular(30),
                //                         gradient: const LinearGradient(
                //                           colors: [
                //                             Color(0xFFFAB558),
                //                             Color(0xFFD30579),
                //                           ],
                //                         ),
                //                       ),
                //                       child: Container(
                //                         decoration: BoxDecoration(
                //                           color: Colors.white,
                //                           borderRadius: BorderRadius.circular(30),
                //                         ),
                //                         child: Center(
                //                           child: Text(
                //                             "Cancel",
                //                             style: TextStyle(
                //                               fontWeight: FontWeight.w500,
                //                               fontSize: 14,
                //                               foreground:
                //                               Paint()
                //                                 ..shader = const LinearGradient(
                //                                   colors: [
                //                                     Color(0xFFFAB558),
                //                                     Color(0xFFD30579),
                //                                   ],
                //                                 ).createShader(
                //                                   Rect.fromLTWH(0, 0, 100, 20),
                //                                 ),
                //                             ),
                //                           ),
                //                         ),
                //                       ),
                //                     ),
                //                   ),
                //                   TextButton(
                //                     onPressed: ()async {
                //                       if(widget.chatListModel.blocked){
                //                         await  context.read<ChatProvider>().unblockUser(widget.chatListModel.id).then((value) {
                //                           if(chatProvider.unBlockingError.isNotEmpty ){
                //                             Navigator.pop(context);
                //                             ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(chatProvider.unBlockingError)));
                //                             chatProvider.clearUnblockState();
                //                           }else{
                //                             Navigator.pop(context);
                //                             Navigator.pop(context);
                //                           }
                //                         },);
                //                       }else{
                //                         await  context.read<ChatProvider>().blockUser(widget.chatListModel.id).then((value) {
                //                           if(chatProvider.blockingError.isNotEmpty ){
                //                             Navigator.pop(context);
                //                             ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(chatProvider.blockingError)));
                //                             chatProvider.clearBlockState();
                //                           }else{
                //                             Navigator.pop(context);
                //                             Navigator.pop(context);
                //                           }
                //                         },);
                //                       }
                //
                //
                //                     },
                //                     child: Container(
                //                       height: 48.h,
                //                       width: 100.w,
                //                       decoration: BoxDecoration(
                //                         borderRadius: BorderRadius.circular(30),
                //                         gradient: const LinearGradient(
                //                           colors: [
                //                             Color(0xFFD30579),
                //                             Color(0xFFFAB558),
                //                           ],
                //                         ),
                //                       ),
                //                       child: Center(
                //                         child: const Text(
                //                           "Yes",
                //                           style: TextStyle(
                //                             fontSize: 16,
                //                             fontWeight: FontWeight.bold,
                //                             color: Colors.white,
                //                           ),
                //                         ),
                //                       ),
                //                     ),
                //                   ),
                //                 ],
                //               ),
                //             ],
                //           );
                //         }
                //     );
                //   },
                // );
              }
            },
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
            SizedBox(width: 8.w),
            InkWell(
              onTap: () {
                showModalBottomSheet(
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
                    return Container(
                      //height: MediaQuery.sizeOf(context).height*0.4,
                      width: double.infinity,
                      padding:  EdgeInsets.all(20),
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        spacing: 10,
                        children: [
                          Container(
                                decoration: BoxDecoration(
                                  border: Border.all(color: AppColors.border, width: 2),
                                  borderRadius: BorderRadius.circular(10),
                                ),
                                child: ListTile(title:  Text("🍵Meet a Coffee"),onTap: () {
                                  context.read<MessageProvider>().sendMessage(
                                    "🍵Meet a Coffee",
                                    widget.id,
                                    "Text",
                                  );
                                  context.pop();
                                },)
                            ),

                          Container(
                              decoration: BoxDecoration(
                                border: Border.all(color: AppColors.border, width: 2),
                                borderRadius: BorderRadius.circular(10),
                              ),
                              child: ListTile(title:  Text("😊 Grab a sweet treat"),onTap: () {
                                context.read<MessageProvider>().sendMessage(
                                  "😊 Grab a sweet treat",
                                  widget.id,
                                  "Text",
                                );
                                context.pop();

                              },)),
                          Container(
                              decoration: BoxDecoration(
                                border: Border.all(color: AppColors.border, width: 2),
                                borderRadius: BorderRadius.circular(10),
                              ),

                              child: ListTile(title:  Text(" 🙌 Visit a new restaurant"),onTap: () {
                                context.read<MessageProvider>().sendMessage(
                                  "🙌 Visit a new restaurant",
                                  widget.id,
                                  "Text",
                                );
                                context.pop();
                              },)),
                          Container(
                              decoration: BoxDecoration(
                                border: Border.all(color: AppColors.border, width: 2),
                                borderRadius: BorderRadius.circular(10),
                              ),
                              child: ListTile(title:  Text("🧳Go for a scenic stroll"),onTap: () {
                                context.read<MessageProvider>().sendMessage(
                                  "🧳Go for a scenic stroll",
                                  widget.id,
                                  "Text",
                                );
                                context.pop();

                              },)),
                        ],
                      ),
                    );
                  },
                );
              },
              child: SvgPicture.asset(
                'assets/icons/attachment_outline.svg',
                width: 24.w,
                height: 24.w,
                colorFilter:  ColorFilter.mode(Color(0xFF8B8A8A), BlendMode.srcIn),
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
                                      MediaQuery.of(context).size.width * 0.8,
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

                                      msg.messageType=="Text"?
                                      Text(
                                        msg.text,
                                        style: TextStyle(
                                          fontSize: 16.sp,
                                          color: const Color(0xFF181818),
                                        ),
                                      ):
                                      Text(
                                        msg.text,
                                        style: TextStyle(
                                          fontSize: 16.sp,
                                          color: const Color(0xFF181818),
                                          fontStyle: FontStyle.italic,
                                          fontWeight: FontWeight.w500
                                        ),
                                      )

                                      ,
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
