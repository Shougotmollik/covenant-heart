import 'package:christian_dating_app/features/prayer/data/model/my_prayer_model.dart';
import 'package:dartz/dartz.dart';
import '../../../core/network/failure.dart';
import '../data/model/prayer_list_model.dart';
import '../data/model/prayer_model.dart';

abstract class PrayerRepository{
  Future<Either<Failure, List<PrayerModel>>>  getPrayerFeed();
  Future<Either<Failure, bool>>  prayed(int id);
  Future<Either<Failure,  List<MyPrayerModel>>>  getMYPrayedFeed();
  Future<Either<Failure,  List<PrayerListModel>>>  getPrayerList(int id);
  Future<Either<Failure,  MyPrayerModel>>  addPrayer(String text);
}