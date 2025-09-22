import 'package:christian_dating_app/core/network/failure.dart';
import 'package:christian_dating_app/features/prayer/data/model/my_prayer_model.dart';
import 'package:christian_dating_app/features/prayer/data/model/prayer_list_model.dart';
import 'package:christian_dating_app/features/prayer/data/model/prayer_model.dart';
import 'package:christian_dating_app/features/prayer/domain/prayer_repository.dart';
import 'package:dartz/dartz.dart';

import '../../../../core/network/api_service.dart';
import '../../../../core/network/error_handle.dart';

class PrayerRepositoryImpl implements PrayerRepository{

  final ApiService _apiService;


  PrayerRepositoryImpl(this._apiService);

  @override
  Future<Either<Failure, List<PrayerModel>>> getPrayerFeed()async {
    try{

      final response = await _apiService.get(
        endPoint: "prayer/feed/",
        requiresToken: true,
      );
      if (response.statusCode == 200) {
        final List<dynamic> data = response.data;
        final prayerFeed = data.map((e) => PrayerModel.fromJson(e)).toList();
        return Right(prayerFeed);

      } else {
        return Left(Failure(response.statusCode!, response.data["message"]));
      }
    }catch(error){
      return Left(ErrorHandler.handle(error).failure);
    }
  }

  @override
  Future<Either<Failure, bool>> prayed(int id) async{
    try{

      final response = await _apiService.post(
        endPoint: "prayer/send-prayer/",
        requiresToken: true,
        data: {
          "request":id
        }
      );
      if (response.statusCode == 201) {
        return Right(true);
      } else {
        return Left(Failure(response.statusCode!, response.data["request"]));
      }
    }catch(error){
      return Left(ErrorHandler.handle(error).failure);
    }
  }

  @override
  Future<Either<Failure, List<MyPrayerModel>>> getMYPrayedFeed()async{

    try{
      final response = await _apiService.get(
        endPoint: "prayer/list-create-prayer/",
        requiresToken: true,
      );
      if (response.statusCode == 200) {
        final List<dynamic> data = response.data;
        final myPrayer = data.map((e) => MyPrayerModel.fromJson(e)).toList();
        return Right(myPrayer);

      } else {
        return Left(Failure(response.statusCode!, response.data["message"]));
      }
    }catch(error){
      return Left(ErrorHandler.handle(error).failure);
    }



  }

  @override
  Future<Either<Failure, List<PrayerListModel>>> getPrayerList(int id) async{

    try{
      final response = await _apiService.get(
        endPoint: "prayer/received/$id/",
        requiresToken: true,
      );
      if (response.statusCode == 200) {
        final List<dynamic> data = response.data;
        final prayerList = data.map((e) => PrayerListModel.fromJson(e)).toList();
        return Right(prayerList);

      } else {
        return Left(Failure(response.statusCode!, response.data["message"]));
      }
    }catch(error){
      return Left(ErrorHandler.handle(error).failure);
    }

  }

  @override
  Future<Either<Failure, MyPrayerModel>> addPrayer(String text)async {
    try{
      final response = await _apiService.post(
        endPoint: "prayer/list-create-prayer/",
        data: {"text" :text},
        requiresToken: true,
      );
      if (response.statusCode == 201) {

        final myPrayer = MyPrayerModel.fromJson(response.data);
        return Right(myPrayer);

      } else {
        return Left(Failure(response.statusCode!, response.data["message"]));
      }
    }catch(error){
      return Left(ErrorHandler.handle(error).failure);
    }


  }



}