import 'package:christian_dating_app/features/home/data/model/advertisement_model.dart';
import 'package:christian_dating_app/features/home/data/model/notification_model.dart';
import 'package:christian_dating_app/features/home/data/model/profile_card_model.dart';
import 'package:dartz/dartz.dart';
import '../../../core/network/failure.dart';

abstract class HomeRepository{
  Future<Either<Failure, List<ProfileCardModel>>>  getFeedProfile();
  Future<Either<Failure,bool>> likeMatch(int receiverID);
  Future<Either<Failure,bool>> disLikeMatch(int receiverID);
  Future<Either<Failure,List<NotificationModel>>> getNotification();
  Future <Either<Failure,AdvertisementModel>> fetchBannerAdd();



}