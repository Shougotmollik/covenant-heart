import 'package:flutter/cupertino.dart';
import '../../data/model/match_user_model.dart';
import '../../domain/match_repository.dart';

class MatchProvider extends ChangeNotifier {
  final MatchRepository matchRepository;

  MatchProvider(this.matchRepository);

  bool _matchesProfileLoading = false;

  bool get matchesProfileLoading => _matchesProfileLoading;

  List<MatchUser> _matchesProfiles = [];

  List<MatchUser> get matchesProfiles => _matchesProfiles;

  String _matchesProfilesError = "";

  String get matchesProfilesError => _matchesProfilesError;

  Future<void> retrieveMatchesProfiles() async {
    _matchesProfileLoading = true;
    notifyListeners();
    final result = await matchRepository.retrieveMatchesProfile();
    result.fold(
      (failure) {
        _matchesProfilesError = failure.message;
        _matchesProfileLoading = false;

        notifyListeners();
      },
      (matchesProfiles) {
        _matchesProfiles = matchesProfiles;
        _matchesProfileLoading = false;
        notifyListeners();
      },
    );
  }
}
