import 'package:christian_dating_app/core/network/failure.dart';
import 'package:christian_dating_app/features/match/data/model/match_user_model.dart';
import 'package:christian_dating_app/features/match/domain/match_repository.dart';
import 'package:dartz/dartz.dart';
import '../../../../core/network/api_service.dart';
import '../../../../core/network/error_handle.dart';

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
}