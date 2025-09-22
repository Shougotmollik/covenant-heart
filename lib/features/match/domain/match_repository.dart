import 'package:dartz/dartz.dart';

import '../../../core/network/failure.dart';
import '../../home/data/model/profile_card_model.dart';
import '../data/model/like_request_user_model.dart';
import '../data/model/match_user_model.dart';

abstract class MatchRepository{
  Future<Either<Failure, List<MatchUser>>>  retrieveMatchesProfile();
  Future<Either<Failure, ProfileCardModel>>  getMatchProfileDetails(int id);
  Future<Either<Failure, List<LikeRequestUser>>>  retrieveLikeRequestedProfile();
  Future<Either<Failure, bool>>  acceptLikeRequest(int id);
}