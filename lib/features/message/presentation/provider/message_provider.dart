import 'package:christian_dating_app/features/message/domain/message_repository.dart';
import 'package:flutter/cupertino.dart';

import '../../data/model/chat_user_model.dart';

class MessageProvider extends ChangeNotifier{
  final MessageRepository messageRepository;
  MessageProvider({required this.messageRepository});


  bool _inboxesLoading = false;
  bool get inboxesLoading => _inboxesLoading;

  String _inboxesError = "";
  String get inboxesError => _inboxesError;

  List<InboxModel> _inboxes = [];
  List<InboxModel> get inboxes => _inboxes;

  Future<void> retrieveInboxes() async{
    _inboxesLoading = true;
    notifyListeners();
    final result = await messageRepository.retrieveInboxes();
    result.fold(
          (failure) {
        _inboxesError = failure.message;
        _inboxesLoading = false;

        notifyListeners();
      },
          (inboxes) {
        _inboxes = inboxes;
        _inboxesLoading = false;
        notifyListeners();
      },
    );
  }

   void clearInboxes() {
     _inboxes = [];
     _inboxesError="";
     _inboxesLoading=false;
     notifyListeners();
   }







}