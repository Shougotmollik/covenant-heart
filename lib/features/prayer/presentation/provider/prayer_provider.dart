import 'package:christian_dating_app/features/prayer/data/model/my_prayer_model.dart';
import 'package:christian_dating_app/features/prayer/domain/prayer_repository.dart';
import 'package:flutter/cupertino.dart';

import '../../data/model/prayer_list_model.dart';
import '../../data/model/prayer_model.dart';

class PrayerProvider extends ChangeNotifier {
  final PrayerRepository prayerRepository;
  PrayerProvider(this.prayerRepository);



  bool _prayerFeedLoading = false;

  bool get prayerFeedLoading => _prayerFeedLoading;

  List<PrayerModel> _prayerFeeds = [];

  List<PrayerModel> get prayerFeeds => _prayerFeeds;

  String _prayerFeedsError = "";

  String get prayerFeedsError => _prayerFeedsError;

  Future<void> retrievePrayerFeed() async {
    _prayerFeedLoading = true;
    notifyListeners();
    final result = await prayerRepository.getPrayerFeed();
    result.fold(
      (failure) {
        _prayerFeedsError = failure.message;
        _prayerFeedLoading = false;
        notifyListeners();
      },
      (prayerFeeds) {
        _prayerFeeds = prayerFeeds;
        _prayerFeedLoading = false;
        notifyListeners();
      },
    );
  }

  void clearPrayedFeedState(){
    _prayerFeedsError="";
    notifyListeners();
  }
  String _prayedError = "";

  String get prayedError => _prayedError;

  Future<void> prayed(int id) async {
    final result = await prayerRepository.prayed(id);

    result.fold(
      (failure) {
        _prayedError = failure.message;
        notifyListeners();
      },
      (isPrayed) {
        int index = _prayerFeeds.indexWhere((element) => element.id == id);
        if (index != -1) {
          _prayerFeeds[index].prayersCount =
              _prayerFeeds[index].prayersCount + 1;
          _prayerFeeds[index].isPrayed = isPrayed;
        }
        notifyListeners();
      },
    );
  }







  bool _myPrayerLoading = false;

  bool get myPrayerLoading => _myPrayerLoading;

  List<MyPrayerModel> _myPrayers = [];

  List<MyPrayerModel> get myPrayers => _myPrayers;

  String _myPrayerError = "";

  String get myPrayerError => _myPrayerError;

  Future<void> retrieveMyPrayer() async {
    _myPrayerLoading = true;
    notifyListeners();
    final result = await prayerRepository.getMYPrayedFeed();
    result.fold(
          (failure) {
            _myPrayerError = failure.message;
        _myPrayerLoading = false;
        notifyListeners();
      },
          (myPrayers) {
            _myPrayers = myPrayers;
        _myPrayerLoading = false;
        notifyListeners();
      },
    );
  }


  void clearRetrieveMyPrayer(){
    _myPrayerError="";
    notifyListeners();
  }



  bool _prayerListLoading = false;

  bool get prayerListLoading => _prayerListLoading;

  List<PrayerListModel> _PrayerList = [];

  List<PrayerListModel> get PrayerList => _PrayerList;

  String _prayerListError = "";

  String get prayerListError => _prayerListError;

  Future<void> getPrayerList(int id) async {
    _prayerListLoading = true;
    notifyListeners();
    final result = await prayerRepository.getPrayerList(id);
    result.fold(
          (failure) {
        _prayerListError = failure.message;
        _prayerListLoading = false;
        notifyListeners();
      },
          (prayerList) {
            _PrayerList = prayerList;
        _prayerListLoading = false;
        notifyListeners();
      },
    );
  }


  void clearPrayerList(){
    _prayerListError="";
    notifyListeners();
  }



  String _addPrayerError = "";
  String get addPrayerError => _addPrayerError;
  bool _addPrayerLoading = false;
  bool get addPrayerLoading => _addPrayerLoading;
  bool _isAdded = false;
  bool get isAdded => _isAdded;

  Future<void> addPrayer(String text) async {
    _addPrayerLoading = true;
    notifyListeners();
    final result = await prayerRepository.addPrayer(text);

    result.fold(
          (failure) {
        _addPrayerError = failure.message;
        _addPrayerLoading = false;
        notifyListeners();
      },
          (myPrayer) {
            _myPrayers.insert(0, myPrayer);
        _addPrayerLoading = false;
        _isAdded = true;
        notifyListeners();
      },
    );

  }


  void clearAddPrayerState(){
    _addPrayerError="";
    _isAdded=false;
    notifyListeners();
  }





















}
