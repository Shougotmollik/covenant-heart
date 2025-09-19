import 'package:christian_dating_app/features/match/domain/match_repository.dart';

import '../../../../core/network/api_service.dart';

class MatchRepositoryImpl implements MatchRepository{

  final ApiService _apiService;

  MatchRepositoryImpl(this._apiService);
}