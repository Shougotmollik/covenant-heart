import 'package:christian_dating_app/constants/app_colors.dart';
import 'package:christian_dating_app/view/home_navigator/message/conversation_screen.dart';
import 'package:christian_dating_app/widgets/primary_app_bar.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class MessageScreen extends StatefulWidget {
  const MessageScreen({super.key});

  @override
  State<MessageScreen> createState() => _MessageScreenState();
}

class _MessageScreenState extends State<MessageScreen> {
  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      height: double.infinity,
      padding: EdgeInsets.symmetric(horizontal: 20.w),
      color: AppColors.surface,
      child: SingleChildScrollView(
        child: Column(
          children: [
            PrimaryAppBar(title: 'Chat', hasBackButton: false),
            ChatTile(
              name: 'Emma Watson',
              message: 'Hey, how are you?',
              time: '3 min ago',
              messageCount: 2,
              imageUrl: 'https://i.pravatar.cc/150?img=5',
            ),
            ChatTile(
              name: 'Liam',
              message: 'Let\'s meet tomorrow.',
              time: '10 min ago',
              messageCount: 5,
              imageUrl: 'https://i.pravatar.cc/150?img=12',
            ),
            ChatTile(
              name: 'Sophia',
              message: 'Can you send me the report?',
              time: '20 min ago',
              messageCount: 1,
              imageUrl: 'https://i.pravatar.cc/150?img=33',
            ),
            ChatTile(
              name: 'Emma',
              message: 'Hey, how are you?',
              time: '3 min ago',
              messageCount: 2,
              imageUrl: 'https://i.pravatar.cc/150?img=5',
            ),
            ChatTile(
              name: 'Liam',
              message: 'Let’s meet tomorrow.',
              time: '10 min ago',
              messageCount: 5,
              imageUrl: 'https://i.pravatar.cc/150?img=12',
            ),
            ChatTile(
              name: 'Sophia',
              message: 'Can you send me the report?',
              time: '20 min ago',
              messageCount: 1,
              imageUrl: 'https://i.pravatar.cc/150?img=33',
            ),
          ],
        ),
      ),
    );
  }
}

class ChatTile extends StatelessWidget {
  final String name;
  final String message;
  final String time;
  final int messageCount;
  final String imageUrl;

  const ChatTile({
    super.key,
    required this.name,
    required this.message,
    required this.time,
    required this.messageCount,
    required this.imageUrl,
  });

  @override
  Widget build(BuildContext context) {
    return ListTile(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (_) => ConversationScreen(name: name, imageUrl: imageUrl),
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
            backgroundImage: NetworkImage(imageUrl),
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
            name,
            style: TextStyle(
              fontWeight: FontWeight.w600,
              fontSize: 14.sp,
              color: AppColors.text,
            ),
          ),
          Text(
            time,
            style: TextStyle(
              fontWeight: FontWeight.w600,
              fontSize: 12.sp,
              color: Colors.grey,
            ),
          ),
        ],
      ),

      subtitle: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Expanded(
            child: Text(
              message,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(fontSize: 12.sp, fontWeight: FontWeight.w400),
            ),
          ),
          if (messageCount > 0)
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
                '$messageCount',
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
