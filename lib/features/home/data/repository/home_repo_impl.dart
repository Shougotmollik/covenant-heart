import 'dart:developer';

import 'package:christian_dating_app/core/network/api_service.dart';
import 'package:christian_dating_app/core/network/failure.dart';
import 'package:christian_dating_app/features/home/data/model/notification_model.dart';
import 'package:christian_dating_app/features/home/domain/home_repository.dart';
import 'package:dartz/dartz.dart';

import '../../../../core/network/error_handle.dart';
import '../model/advertisement_model.dart';
import '../model/profile_card_model.dart';

class HomeRepositoryImpl implements HomeRepository{
  final ApiService _apiService;
  HomeRepositoryImpl(this._apiService);

  @override
  Future<Either<Failure,  List<ProfileCardModel>>> getFeedProfile()async  {

    try{
      final response = await _apiService.get(
        endPoint: "match/profiles/",
        requiresToken: true,
      );
      if (response.statusCode == 200) {
        final List<dynamic> data = response.data;
        final profileCards = data.map((e) => ProfileCardModel.fromJson(e)).toList();
        return Right(profileCards);

      } else {
        return Left(Failure(response.statusCode!, response.data["message"]));
      }
    }catch(error){
      log(error.toString());
      return Left(ErrorHandler.handle(error).failure);
    }

  }

  @override
  Future<Either<Failure, bool>> likeMatch(int receiverID)async {
    try{
      final response = await _apiService.post(
          endPoint: "match/send-request/",
          requiresToken: true,
          data:{
            "receiver": receiverID
          }
      );
      if (response.statusCode == 201) {

        return Right(true);

      } else {
        return Left(Failure(response.statusCode!, "Something went wrong"));
      }
    }catch(error){
      return Left(ErrorHandler.handle(error).failure);
    }
  }

  @override
  Future<Either<Failure, bool>> disLikeMatch(int receiverID) async{
    try{
      final response = await _apiService.post(
        endPoint: "match/unlike-user/$receiverID/",
        requiresToken: true,
      );
      if (response.statusCode == 201) {

        return Right(true);

      } else {
        return Left(Failure(response.statusCode!, "Something went wrong"));
      }
    }catch(error){
      return Left(ErrorHandler.handle(error).failure);
    }
  }

  @override
  Future<Either<Failure, List<NotificationModel>>> getNotification() async{

    try{
      final response = await _apiService.get(
        endPoint: "notification/list/",
        requiresToken: true,
      );
      if (response.statusCode == 200) {
        final List<dynamic> data = response.data;
        final notifications = data.map((e) => NotificationModel.fromJson(e)).toList();
        return Right(notifications);
      } else {
        return Left(Failure(response.statusCode!, response.data["message"]));
      }
    }catch(error){
      return Left(ErrorHandler.handle(error).failure);
    }
  }

  @override
  Future<Either<Failure, AdvertisementModel>> fetchBannerAdd() async{

    try{
      final response = await _apiService.get(
        endPoint: "administration/ad/fetch/",
        requiresToken: true,
      );
      if (response.statusCode == 200) {
        final data = response.data;
        final adModel = AdvertisementModel.fromJson(data);
        return Right(adModel);
      } else {
        return Left(Failure(response.statusCode!, response.data["message"]));
      }
    }catch(error){
      return Left(ErrorHandler.handle(error).failure);
    }

  }







}