import 'package:christian_dating_app/routes.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';

import '../../../auth/presentation/provider/auth_provider.dart';
import '../../../message/presentation/screen/conversation_screen.dart';
import '../provider/match_provider.dart';
import '../widget/matches_list_widget.dart';

class MatchesListScreen extends StatefulWidget {
  const MatchesListScreen({super.key});

  @override
  State<MatchesListScreen> createState() => _MatchesListScreenState();
}

class _MatchesListScreenState extends State<MatchesListScreen> {
  @override
  void initState() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final matchProvider = context.read<MatchProvider>();
      matchProvider.retrieveMatchesProfiles();
    });
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    final matchProvider = context.watch<MatchProvider>();
    final authProvider = context.watch<AuthProvider>();
    if (matchProvider.matchesProfileLoading) {
      return Center(child: CircularProgressIndicator());
    }
    if (matchProvider.matchesProfilesError.isNotEmpty) {
      return Center(child: Text(matchProvider.matchesProfilesError));
    }
    if (matchProvider.matchesProfiles.isNotEmpty) {
      return ListView.builder(
        itemCount: matchProvider.matchesProfiles.length,
        itemBuilder: (context, index) {
          final profile = matchProvider.matchesProfiles[index];
          return MatchesListWidget(
            matchUser: profile,
            onViewProfile: () {
              context.push(
                CustomRouts.matchProfileDetails,
                extra: authProvider.userModel!.userId == profile.sender.id
                    ? profile.receiver.id
                    : profile.sender.id,
              );
            },
            onMessage: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => ConversationScreen(
                    name: authProvider.userModel!.userId == profile.sender.id
                        ? profile.receiver.fullName
                        : profile.sender.fullName,
                    imageUrl:
                        authProvider.userModel!.userId == profile.sender.id
                        ? profile.receiver.photo
                        : profile.sender.photo,
                    inboxID: profile.inboxId,
                    id: profile.id,
                    isBlocked: profile.blocked,
                    chatUserID: authProvider.userModel!.userId == profile.sender.id
                        ? profile.receiver.id
                        : profile.sender.id,
                    isOnline: authProvider.userModel!.userId == profile.sender.id
                        ? profile.receiver.isOnline
                        : profile.sender.isOnline,
                    isshowOnline: authProvider.userModel!.userId == profile.sender.id
                        ? profile.receiver.showOnlineStatus
                        : profile.sender.showOnlineStatus,
                  ),
                ),
              );
            },
          );
        },
      );
    }
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            'No matched profiles!',
            style: TextStyle(fontSize: 24.sp, fontWeight: FontWeight.bold),
            textAlign: TextAlign.center,
          ),
          SizedBox(height: 24.h),
          Text(
            'You don’t have any matched profiles.\nSend match requests to connect!',
            style: TextStyle(fontSize: 16.sp, fontWeight: FontWeight.w400),
            textAlign: TextAlign.center,
          ),
          SizedBox(height: 20.h),
        ],
      ),
    );
  }
}
