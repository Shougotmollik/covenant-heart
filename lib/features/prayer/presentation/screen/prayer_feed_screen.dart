import 'package:christian_dating_app/features/prayer/presentation/provider/prayer_provider.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';

import '../../../../utils.dart' as utils;
import '../widgets/prayer_card.dart';

class PrayerFeedScreen extends StatefulWidget {
  const PrayerFeedScreen({super.key});

  @override
  State<PrayerFeedScreen> createState() => _PrayerFeedScreenState();
}

class _PrayerFeedScreenState extends State<PrayerFeedScreen> {
  @override
  void initState() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final prayerProvider = context.read<PrayerProvider>();
      prayerProvider.clearPrayedFeedState();
      prayerProvider.retrievePrayerFeed();
    });
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    final prayerProvider = context.watch<PrayerProvider>();

    if(prayerProvider.prayerFeedLoading) {
      return Center(child: CircularProgressIndicator(),);
    }
    if(prayerProvider.prayerFeedsError.isNotEmpty) {
      return Center(
        child: Text(prayerProvider.prayerFeedsError),
      );

    }
    if(prayerProvider.prayerFeeds.isNotEmpty){
      return ListView.builder(
        itemCount: prayerProvider.prayerFeeds.length,
        itemBuilder: (context, index) {
          final prayerModel = prayerProvider.prayerFeeds[index];
          return PrayerCard(prayerModel: prayerModel);
        },
      );
    }
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            'No Feed Available !',
            style: TextStyle(fontSize: 20.sp, fontWeight: FontWeight.normal),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );

  }
}
