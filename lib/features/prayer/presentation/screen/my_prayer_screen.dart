import 'package:christian_dating_app/features/prayer/presentation/widgets/my_prayer_card.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';

import '../provider/prayer_provider.dart';
import '../widgets/prayer_card.dart';

class MyPrayerScreen extends StatefulWidget {
  const MyPrayerScreen({super.key});

  @override
  State<MyPrayerScreen> createState() => _MyPrayerScreenState();
}

class _MyPrayerScreenState extends State<MyPrayerScreen> {

  @override
  void initState() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final prayerProvider = context.read<PrayerProvider>();
      prayerProvider.clearRetrieveMyPrayer();
      prayerProvider.retrieveMyPrayer();
    });
    super.initState();
  }


  @override
  Widget build(BuildContext context) {
    final prayerProvider = context.watch<PrayerProvider>();

    if(prayerProvider.myPrayerLoading) {
      return Center(child: CircularProgressIndicator(),);
    }
    if(prayerProvider.myPrayerError.isNotEmpty) {
      return Center(
        child: Text(prayerProvider.myPrayerError),
      );

    }
    if(prayerProvider.myPrayers.isNotEmpty){
      return ListView.builder(
        itemCount: prayerProvider.myPrayers.length,
        itemBuilder: (context, index) {
          final prayerModel = prayerProvider.myPrayers[index];
          return MyPrayerCard(prayerModel: prayerModel,);
        },
      );
    }
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            'No Prayer Available !',
            style: TextStyle(fontSize: 20.sp, fontWeight: FontWeight.normal),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );

  }
}
