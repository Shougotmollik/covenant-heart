import 'package:christian_dating_app/features/match/data/model/like_request_user_model.dart';
import 'package:flutter/cupertino.dart';
import '../../../home/data/model/profile_card_model.dart';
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






  bool _matchProfileDetailsLoading = false;
  bool get matchProfileDetailsLoading => _matchProfileDetailsLoading;
  ProfileCardModel? _matchProfileDetails;
  ProfileCardModel? get matchProfileDetails => _matchProfileDetails;
  String _matchProfileDetailsError = "";
  String get matchProfileDetailsError => _matchProfileDetailsError;

  Future<void> getMatchProfileDetails(int id) async {
    _matchProfileDetailsLoading = true;
    notifyListeners();
    final result = await matchRepository.getMatchProfileDetails(id);
    result.fold(
      (failure) {
        _matchProfileDetailsError = failure.message;
        _matchProfileDetailsLoading = false;
        notifyListeners();
      },
      (matchProfile) {
        _matchProfileDetails = matchProfile;
        _matchProfileDetailsLoading = false;
        notifyListeners();
      },
    );
  }

  void clearMatchProfileDetails(){
    _matchProfileDetailsError="";
    _matchProfileDetails = null;
    notifyListeners();
  }


  bool _likeRequestedProfileLoading = false;
  bool get likeRequestedProfileLoading => _likeRequestedProfileLoading;
  List<LikeRequestUser> _likeRequestedProfiles = [];
  List<LikeRequestUser> get likeRequestedProfiles => _likeRequestedProfiles;
  String _likeRequestedProfilesError = "";
  String get likeRequestedProfilesError => _likeRequestedProfilesError;




  Future<void> retrieveLikeRequestedProfiles() async {
    _likeRequestedProfileLoading = true;
    notifyListeners();
    final result = await matchRepository.retrieveLikeRequestedProfile();
    result.fold(
          (failure) {
        _likeRequestedProfilesError = failure.message;
        _likeRequestedProfileLoading = false;
        notifyListeners();
      },
          (likeRequestedProfiles) {
        _likeRequestedProfiles =  likeRequestedProfiles;
        _likeRequestedProfileLoading = false;
        notifyListeners();
      },
    );
  }


  void clearRetrieveLikeRequestedProfiles(){
    _likeRequestedProfilesError="";
    _likeRequestedProfiles = [];
    notifyListeners();
  }



  bool _acceptLikeRequestLoading = false;
  bool get acceptLikeRequestLoading => _acceptLikeRequestLoading;
  String _acceptLikeRequestError = "";
  String get acceptLikeRequestError => _acceptLikeRequestError;
  bool _isLikeRequestAccepted = false;
  bool get isLikeRequestAccepted => _isLikeRequestAccepted;

  Future<void> acceptLikeRequest(int id) async {
    _acceptLikeRequestLoading = true;
    notifyListeners();
    final result = await matchRepository.acceptLikeRequest(id);
    result.fold(
          (failure) {
        _acceptLikeRequestError = failure.message;
        _acceptLikeRequestLoading = false;
        notifyListeners();
      },
          (isAccepted) {
        _likeRequestedProfiles.removeWhere((element) => element.id == id);
        _isLikeRequestAccepted = isAccepted;
        _acceptLikeRequestLoading = false;
        notifyListeners();
      },
    );
  }
  void clearAcceptLikeRequest(){
    _acceptLikeRequestError="";
    _isLikeRequestAccepted = false;
    notifyListeners();
  }











}
