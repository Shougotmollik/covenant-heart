import 'package:christian_dating_app/features/home/domain/home_repository.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter_card_swiper/flutter_card_swiper.dart';

import '../../data/model/advertisement_model.dart';
import '../../data/model/notification_model.dart';
import '../../data/model/profile_card_model.dart';

class HomeProvider extends ChangeNotifier{
  final HomeRepository homeRepository;
  HomeProvider(this.homeRepository);



  final CardSwiperController controller = CardSwiperController();

  bool _profileCardLoading = false;

  bool get profileCardLoading => _profileCardLoading;

  String _profileCardErrorMessage = "";

  String get profileCardErrorMessage => _profileCardErrorMessage;

  List<ProfileCardModel> _profileCardModel = [];

  List<ProfileCardModel> get profileCardModel => _profileCardModel;

  Future<void> getProfileCard() async {
    _profileCardLoading = true;
    notifyListeners();
    final result = await homeRepository.getFeedProfile();
    result.fold(
          (failure) {
        _profileCardErrorMessage = failure.message;
        _profileCardLoading = false;

        notifyListeners();
      },
          (profileCardModel) {
        _profileCardModel = profileCardModel;
        _profileCardLoading = false;
        notifyListeners();
      },
    );
  }

  void clearUsers() {
    _profileCardModel.clear();
    notifyListeners();
  }

  void resetProfileCardState() {
    _profileCardErrorMessage = '';
    notifyListeners();
  }

final List<SwipeAction> _queue = [];
bool _isProcessing = false;

void enqueueAction(int receiverID, SwipeActionType type) {
  _queue.add(SwipeAction(receiverID: receiverID, type: type));
  _processQueue();
}

Future<void> _processQueue() async {
  if (_isProcessing || _queue.isEmpty) return;

  _isProcessing = true;

  while (_queue.isNotEmpty) {
    final action = _queue.removeAt(0);


    if (action.type == SwipeActionType.like) {
      await _likeUser(action.receiverID);
    } else {
      await _dislikeUser(action.receiverID);
    }

  }

  _isProcessing = false;
}



String? _lastLikeDislikeError;
String? get lastLikeDislikeError => _lastLikeDislikeError;

Future<void> _likeUser(int receiverID) async {
  final result = await homeRepository.likeMatch(receiverID);

  result.fold((failure) {

    _lastLikeDislikeError = failure.message;
    notifyListeners();


  }, (success) {});
}

Future<void> _dislikeUser(int receiverID) async {
  final result = await homeRepository.disLikeMatch(receiverID);
  result.fold((failure) {
    _lastLikeDislikeError = failure.message;
    notifyListeners();
  }, (success) {});
}

void clearLastLikeDislikeError(){
  if (_lastLikeDislikeError != null) {
    _lastLikeDislikeError = null;
    notifyListeners();
  }

}


 bool _notificationLoading = false;
  bool get notificationLoading => _notificationLoading;

  String _notificationError = "";
  String get notificationError => _notificationError;


  List<NotificationModel> _notifications = [];
  List<NotificationModel> get notifications => _notifications;





  Future<void> getNotifications() async {
    _notificationLoading = true;
    notifyListeners();
    final result = await homeRepository.getNotification();
    result.fold(
          (failure) {
        _notificationError = failure.message;
        _notificationLoading = false;

        notifyListeners();
      },
          (notifications) {
        _notifications = notifications;
        _notificationLoading = false;
        notifyListeners();
      },
    );
  }

  void clearNotifications() {
    _notificationError = "";
    _notifications.clear();
    notifyListeners();
  }



  bool _fetchAdding = false;
  bool get fetchAdding => _fetchAdding;

  AdvertisementModel? _advertisementModel;
  AdvertisementModel? get advertisementModel => _advertisementModel;


  Future<void> getAdvertisement() async {
    _fetchAdding = true;
    _advertisementModel = null;
    notifyListeners();
    final result = await homeRepository.fetchBannerAdd();
    result.fold(
          (failure) {
        _fetchAdding = false;
        notifyListeners();
      },
          (advertisementModel) {
        _advertisementModel = advertisementModel;
        _fetchAdding = false;
        notifyListeners();
      },
    );
  }


  void clearAdvertisement() {
    _advertisementModel = null;
  }























}



































enum SwipeActionType { like, dislike }

class SwipeAction {
  final int receiverID;
  final SwipeActionType type;

  SwipeAction({required this.receiverID, required this.type});
}
