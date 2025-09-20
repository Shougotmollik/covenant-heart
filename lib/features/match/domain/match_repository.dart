import 'package:dartz/dartz.dart';

import '../../../core/network/failure.dart';
import '../data/model/match_user_model.dart';

abstract class MatchRepository{
  Future<Either<Failure, List<MatchUser>>>  retrieveMatchesProfile();

}