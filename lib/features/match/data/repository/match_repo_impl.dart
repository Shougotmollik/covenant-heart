import 'dart:developer';

import 'package:christian_dating_app/core/network/failure.dart';
import 'package:christian_dating_app/features/match/data/model/like_request_user_model.dart';
import 'package:christian_dating_app/features/match/data/model/match_user_model.dart';
import 'package:christian_dating_app/features/match/domain/match_repository.dart';
import 'package:dartz/dartz.dart';
import '../../../../core/network/api_service.dart';
import '../../../../core/network/error_handle.dart';
import '../../../home/data/model/profile_card_model.dart';

class MatchRepositoryImpl implements MatchRepository{

  final ApiService _apiService;
  MatchRepositoryImpl(this._apiService);

  @override
  Future<Either<Failure, List<MatchUser>>> retrieveMatchesProfile() async{
    try{

      final response = await _apiService.get(
        endPoint: "match/list/",
        requiresToken: true,
      );
      if (response.statusCode == 200) {
        final List<dynamic> data = response.data;
        final matchestProfiles = data.map((e) => MatchUser.fromJson(e)).toList();
        return Right(matchestProfiles);

      } else {
        return Left(Failure(response.statusCode!, response.data["message"]));
      }
    }catch(error){
      return Left(ErrorHandler.handle(error).failure);
    }
  }

  @override
  Future<Either<Failure, ProfileCardModel>> getMatchProfileDetails(int id) async{
    try{

      final response = await _apiService.get(
        endPoint: "user/view-user-details/$id/",
        requiresToken: true,
      );
      if (response.statusCode == 200) {
        final matchProfile = ProfileCardModel.fromJson(response.data);
        return Right(matchProfile);

      } else {
        return Left(Failure(response.statusCode!, response.data["message"]));
      }
    }catch(error){
      log(error.toString());
      return Left(ErrorHandler.handle(error).failure);
    }
  }

  @override
  Future<Either<Failure, List<LikeRequestUser>>> retrieveLikeRequestedProfile()async {
    try{

      final response = await _apiService.get(
        endPoint: "match/likes/",
        requiresToken: true,
      );
      if (response.statusCode == 200) {
        final List<dynamic> data = response.data;
        final likeRequestedProfiles = data.map((e) => LikeRequestUser.fromJson(e)).toList();
        return Right(likeRequestedProfiles);

      } else {
        return Left(Failure(response.statusCode!, response.data["message"]));
      }
    }catch(error){
      return Left(ErrorHandler.handle(error).failure);
    }


  }

  @override
  Future<Either<Failure, bool>> acceptLikeRequest(int id)async {

    try{
      final response = await _apiService.put(
        endPoint: "match/accept-request/$id/",
        requiresToken: true,
      );
      if (response.statusCode == 200) {
        return Right(true);
      } else {
        return Left(Failure(response.statusCode!, response.data["message"]));
      }
    }catch(error){
      log(error.toString());
      return Left(ErrorHandler.handle(error).failure);
    }

  }
}