import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import '../../../../routes.dart';
import '../../../../utils.dart' as utils;
import '../../../auth/presentation/provider/auth_provider.dart';
import '../provider/match_provider.dart';
import '../widget/like_requested_widget.dart';

class LikeRequestScreen extends StatefulWidget {
  const LikeRequestScreen({super.key});

  @override
  State<LikeRequestScreen> createState() => _LikeRequestScreenState();
}

class _LikeRequestScreenState extends State<LikeRequestScreen> {

  @override
  void initState() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final matchProvider = context.read<MatchProvider>();
      matchProvider.clearRetrieveLikeRequestedProfiles();
      matchProvider.retrieveLikeRequestedProfiles();
    },);
    super.initState();
  }


  @override
  Widget build(BuildContext context) {
    final matchProvider = context.watch<MatchProvider>();
    final authProvider = context.watch<AuthProvider>();
    if(matchProvider.likeRequestedProfileLoading) {
      return Center(child: CircularProgressIndicator(),);
    }
    if(matchProvider.likeRequestedProfilesError.isNotEmpty) {
      return Center(
        child: Text(matchProvider.matchesProfilesError),
      );
    }
    if(matchProvider.likeRequestedProfiles.isNotEmpty){
      return ListView.builder(
        itemCount: matchProvider.likeRequestedProfiles.length,
        itemBuilder: (context, index) {
          final profile = matchProvider.likeRequestedProfiles[index];
          return LikeRequestedWidget(
            likeRequestUser: profile,
            onViewProfile: () {
             context.push(CustomRouts.matchProfileDetails,extra: authProvider.userModel!.userId == profile.sender.id? profile.receiver.id : profile.sender.id);
            },

            onRequestAccepted: () {
              final matchProvider = context.read<MatchProvider>();
              matchProvider.clearAcceptLikeRequest();
              matchProvider.acceptLikeRequest(profile.id).then((_) {
                if(mounted){
                  if(matchProvider.isLikeRequestAccepted){
                    utils.showCustomToast(text: "Successfully Accepted",toastType: utils.ToastTypesInfo(utils.ToastTypes.success));

                  }else if(matchProvider.acceptLikeRequestError.isNotEmpty){
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(content: Text(matchProvider.acceptLikeRequestError)),
                    );
                  }
                }
              });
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
            'No Requested profiles!',
            style: TextStyle(fontSize: 22.sp, fontWeight: FontWeight.w500),
            textAlign: TextAlign.center,
          ),
          SizedBox(height: 24.h),
          Text(
            'You don’t have any requested profiles.\nSend match requests to connect!',
            style: TextStyle(fontSize: 16.sp, fontWeight: FontWeight.w400),
            textAlign: TextAlign.center,
          ),
          SizedBox(height: 20.h),
        ],
      ),
    );
  }
}
