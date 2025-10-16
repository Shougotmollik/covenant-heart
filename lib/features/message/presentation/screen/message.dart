import 'package:cached_network_image/cached_network_image.dart';
import 'package:christian_dating_app/features/message/presentation/provider/message_provider.dart';
import 'package:provider/provider.dart';
import 'package:intl/intl.dart';
import '../../../../core/constants/app_colors.dart';
import 'package:christian_dating_app/widgets/primary_app_bar.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../data/model/chat_user_model.dart';
import 'conversation_screen.dart';

class MessageScreen extends StatefulWidget {
  const MessageScreen({super.key});

  @override
  State<MessageScreen> createState() => _MessageScreenState();
}

class _MessageScreenState extends State<MessageScreen> {
  @override
  void initState() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final matchProvider = context.read<MessageProvider>();
      matchProvider.clearInboxes();
      matchProvider.retrieveInboxes();
    });
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    final messageProvider = context.watch<MessageProvider>();
    return Container(
      width: double.infinity,
      height: double.infinity,
      padding: EdgeInsets.symmetric(horizontal: 20.w),
      color: AppColors.surface,
      child: Column(
        children: [
          PrimaryAppBar(title: 'Chat', hasBackButton: false),

          Expanded(
            child: messageProvider.inboxesLoading
                ? Center(child: CircularProgressIndicator())
                : messageProvider.inboxesError.isNotEmpty
                ? Center(child: Text(messageProvider.inboxesError))
                : messageProvider.inboxes.isEmpty
                ? Center(child: Text('No Chats Available !'))
                : ListView.builder(
                    itemCount: messageProvider.inboxes.length,
                    itemBuilder: (context, index) {
                      final inbox = messageProvider.inboxes[index];
                      return ChatTile(inbox: inbox);
                    },
                  ),
          ),
        ],
      ),
    );
  }
}

class ChatTile extends StatefulWidget {
  final InboxModel inbox;

  const ChatTile({super.key, required this.inbox});

  @override
  State<ChatTile> createState() => _ChatTileState();
}

class _ChatTileState extends State<ChatTile> {
  String formatChatTimestamp(DateTime dateTime) {
    final now = DateTime.now();
    final difference = now.difference(dateTime);

    if (difference.inDays == 0 && dateTime.day == now.day) {
      // Today → only time
      return DateFormat('h:mm a').format(dateTime);
    } else if (difference.inDays == 1 ||
        (now.day - dateTime.day == 1 && now.month == dateTime.month)) {
      // Yesterday
      return "Yesterday, ${DateFormat('h:mm a').format(dateTime)}";
    } else if (difference.inDays < 7) {
      // Last 7 days → weekday + time
      return DateFormat('EEE, h:mm a').format(dateTime);
    } else if (dateTime.year == now.year) {
      // Same year → month + day + time
      return DateFormat('MMM d, h:mm a').format(dateTime);
    } else {
      // Older → include year
      return DateFormat('MMM d, yyyy h:mm a').format(dateTime);
    }
  }

  @override
  Widget build(BuildContext context) {
    return ListTile(
      onTap: () async{
      await Navigator.push(
          context,
          MaterialPageRoute(
            builder: (_) => ConversationScreen(
              name: widget.inbox.chatUser.name,
              imageUrl: widget.inbox.chatUser.photo,
              inboxID: widget.inbox.inboxId,
              id: widget.inbox.id,
              isBlocked:  widget.inbox.blocked,
              chatUserID:  widget.inbox.chatUser.id,
              isOnline:  widget.inbox.chatUser.isOnline,
              isshowOnline:  widget.inbox.chatUser.showOnlineStatus,

            ),
          ),
        );
      },
      contentPadding: EdgeInsets.symmetric(vertical: 8.h),
      leading: Container(
        padding: EdgeInsets.all(2.r),
        decoration: const BoxDecoration(
          shape: BoxShape.circle,
          color: AppColors.primary,
        ),
        child: Container(
          padding: EdgeInsets.all(2.5.r),
          decoration: const BoxDecoration(
            color: Colors.white,
            shape: BoxShape.circle,
          ),
          child: CircleAvatar(
            radius: 24.r,
            backgroundImage: CachedNetworkImageProvider(
              widget.inbox.chatUser.photo,
            ),
            backgroundColor: Colors.white,
          ),
        ),
      ),
      title: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        crossAxisAlignment: CrossAxisAlignment.baseline,
        textBaseline: TextBaseline.alphabetic,
        children: [
          Text(
            widget.inbox.chatUser.name,
            style: TextStyle(
              fontWeight: FontWeight.w600,
              fontSize: 14.sp,
              color: AppColors.text,
            ),
          ),
          widget.inbox.lastMessage != null
              ? Text(
                  formatChatTimestamp(widget.inbox.lastMessage!.timestamp),
                  style: TextStyle(
                    fontWeight: FontWeight.w600,
                    fontSize: 12.sp,
                    color: Colors.grey,
                  ),
                )
              : SizedBox.shrink(),
        ],
      ),

      subtitle: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          widget.inbox.lastMessage != null
              ? Expanded(
                  child: Text(
                    widget.inbox.lastMessage!.message,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      fontSize: 12.sp,
                      fontWeight: FontWeight.w400,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                )
              : SizedBox.shrink(),
          if (widget.inbox.unseenCount > 0)
            Container(
              margin: EdgeInsets.only(left: 10.w),
              width: 18.w,
              height: 18.h,
              decoration: BoxDecoration(
                color: AppColors.primary,
                shape: BoxShape.circle,
              ),
              alignment: Alignment.center,
              child: Text(
                widget.inbox.unseenCount.toString(),
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 10.sp,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
        ],
      ),
    );
  }
}
