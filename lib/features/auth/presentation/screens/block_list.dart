import 'package:cached_network_image/cached_network_image.dart';
import 'package:christian_dating_app/widgets/primary_app_bar.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:provider/provider.dart';

import '../../../../core/constants/app_colors.dart';
import '../provider/auth_provider.dart';

class BlockListScreen extends StatefulWidget {
  const BlockListScreen({super.key});

  @override
  State<BlockListScreen> createState() => _BlockListScreenState();
}

class _BlockListScreenState extends State<BlockListScreen> {
  Widget _blockedItem({required String image, required String name,required AuthProvider authProvider, required int blockedUserId}) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(12.w),
      margin: EdgeInsets.only(left: 20.w, right: 20.w, bottom: 20.w),
      decoration: BoxDecoration(
        color: AppColors.containerBg,
        borderRadius: BorderRadius.circular(12.r),
        boxShadow: [
          BoxShadow(
            color: Color(0xff242424).withValues(alpha: 0.1),
            blurRadius: 20.w,
          ),
        ],
      ),
      child: Row(
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(28.r),
            child: CachedNetworkImage(
              imageUrl: image,
              width: 56.w,
              height: 56.w,
            ),
          ),
          SizedBox(width: 12.w),
          Expanded(
            child: Text(
              name,
              style: TextStyle(
                color: AppColors.text,
                fontSize: 16.sp,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
          SizedBox(width: 12.w),
          InkWell(
            onTap: () {
              context.read<AuthProvider>().unblockUser(blockedUserId).then((_) {

                if(authProvider.unblockErrorMessage.isNotEmpty){
                  ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(authProvider.unblockErrorMessage)));
                }else{
                  ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(authProvider.unblockSuccessMessage)));
                }

              },);
            },
            child:


            authProvider.unblockLoading?
            SpinKitWave(color: Colors.black,size: 18,):
            Container(
              padding: EdgeInsets.all(6.w),
              decoration: BoxDecoration(
                border: Border.all(color: Colors.red[400]!),
                borderRadius: BorderRadius.circular(6.r),
              ),
              child:


              Text(
                'Unblock',
                style: TextStyle(
                  color: Colors.red[400],
                  fontSize: 12.sp,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  @override
  void initState() {
    WidgetsBinding.instance.addPostFrameCallback((timeStamp) {
      final authProvider = context.read<AuthProvider>();
      authProvider.getBlockList();
    });

    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    final authProvider = context.watch<AuthProvider>();
    return Scaffold(
      backgroundColor: AppColors.surface,
      appBar: AppBar(
        title: Text("Block List"),
        backgroundColor: AppColors.surface,
      ),

      body: authProvider.blockListLoading
          ? Center(child: CircularProgressIndicator())
          : authProvider.blockList.isNotEmpty
          ? Container(
              width: double.infinity,
              height: double.infinity,
              color: AppColors.surface,
              child: ListView.builder(
                itemBuilder: (context, index) {
                  final blockedUser = authProvider.blockList[index].blockedUser;
                  return _blockedItem(
                    image: blockedUser.photo,
                    name: blockedUser.fullName,
                    authProvider:  authProvider,
                    blockedUserId: authProvider.blockList[index].id,
                  );
                },
                itemCount: authProvider.blockList.length,
              ),
            )
          : authProvider.blockListErrorMessage.isNotEmpty
          ? Center(
              child: Text(
                authProvider.blockListErrorMessage,
                style: TextStyle(
                  color: AppColors.text,
                  fontSize: 16.sp,
                  fontWeight: FontWeight.w600,
                ),
              ),
            )
          : Center(
              child: Text(
                'No blocked users',
                style: TextStyle(
                  color: AppColors.text,
                  fontSize: 16.sp,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
    );
  }
}
