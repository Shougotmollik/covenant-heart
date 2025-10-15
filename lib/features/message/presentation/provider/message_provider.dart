import 'dart:async';
import 'dart:convert';
import 'dart:developer';
import 'package:christian_dating_app/features/message/domain/message_repository.dart';
import 'package:flutter/cupertino.dart';
import '../../data/model/chat_user_model.dart';
import '../../data/model/message_model.dart';
import '../../data/model/scripture_model.dart';
import '../../socket_service.dart';

class MessageProvider extends ChangeNotifier {
  final MessageRepository messageRepository;
  final SocketService socketService;
  StreamSubscription? _socketSubscription;

  MessageProvider({
    required this.socketService,
    required this.messageRepository,
  });

  bool _inboxesLoading = false;

  bool get inboxesLoading => _inboxesLoading;

  String _inboxesError = "";

  String get inboxesError => _inboxesError;

  List<InboxModel> _inboxes = [];

  List<InboxModel> get inboxes => _inboxes;

  Future<void> retrieveInboxes() async {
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
        if (_socketSubscription != null) return;
        _socketSubscription = socketService.socketResponse.listen((message) {
          log("message: ${message.toString()}");
          if (message["type"] == "message.chat") {
            try {
              log("incoming message from socket : ${message["data"]}");
              final newMessage = Message.fromJson(message["data"]);
              final inboxIndex = _inboxes.indexWhere((inbox) => inbox.inboxId == newMessage.inboxID);
              log("Find index: ${inboxIndex.toString()}");
              if (inboxIndex != -1) {
                final inbox = _inboxes[inboxIndex];
                log("find index object: ${inbox.toString()}");
                inbox.lastMessage!.message= newMessage.text;
                inbox.lastMessage!.timestamp= newMessage.timestamp;
                inbox.unseenCount += 1;
                log("find updated object: ${inbox.toString()}");
                //here i just move this into the top of the list
                _inboxes.insert(0, _inboxes.removeAt(inboxIndex));
                notifyListeners();
              }

            } catch (e) {
              log("Error parsing message: $e");
            }
          }
        });

      },
    );
  }

  void clearInboxes() {
    _inboxes = [];
    _inboxesError = "";
    _inboxesLoading = false;
    notifyListeners();
  }



  bool _messageLoading = false;
  bool get messageLoading => _messageLoading;
  String _messageError = "";
  String get messageError => _messageError;
  List<Message> _messages = [];
  List<Message> get messages => _messages;
  bool _isBlocked = false;
  bool get isBlocked => _isBlocked;

  Future<void> retrieveMessages(String inboxId) async {
    _messageLoading = true;
    notifyListeners();
    final result = await messageRepository.retrieveMessages(inboxId);
    result.fold(
      (failure) {
        _messageError = failure.message;
        _messageLoading = false;
        notifyListeners();
      },
      (messages) {
        socketService.sendEvent("join.chat", inboxId);
        _messages = messages.messages.reversed.toList();
        _isBlocked= messages.blocked;
        _messageLoading = false;
        startListening();
        notifyListeners();
      },
    );
  }



  Future<void> leaveChat(String inboxId) async {
    socketService.sendEvent("leave.chat", inboxId);
    stopListening();
  }

  void clearMessages() {
    _messages = [];
    _messageError = "";
    _messageLoading = false;
    notifyListeners();
  }

  Future<void> sendMessage(String text, int inboxId, String type) async {
    socketService.sendMessage(text, inboxId, type);
  }

  void startListening() {
    if (_socketSubscription != null) return;
    _socketSubscription = socketService.socketResponse.listen((message) {

      if (message["type"] == "chat.message") {
          log("incoming message from socket : ${message["data"]}");
        try {
          final newMessage = Message.fromJson(message["data"]);
          log("find message object: ${newMessage.toString()}");
          // if (_messages.any((element) => element.id == newMessage.id)) return;
          _messages.insert(0, newMessage);
          notifyListeners();
        } catch (e) {
          log("Error parsing message: $e");
        }
      }
    });
  }

  void stopListening() {
    _socketSubscription?.cancel();
    _socketSubscription = null;
  }

  bool _scriptureLoading = false;

  bool get scriptureLoading => _scriptureLoading;
  String _scriptureError = "";

  String get scriptureError => _scriptureError;

  List<ScriptureModel> _scriptures = [];

  List<ScriptureModel> get scriptures => _scriptures;

  Future<void> getScripture(String key) async {
    _scriptureLoading = true;
    notifyListeners();
    final result = await messageRepository.getScripture(key);
    result.fold(
      (failure) {
        _scriptureError = failure.message;
        _scriptureLoading = false;
        notifyListeners();
      },
      (scriptures) {
        _scriptures = scriptures;
        _scriptureLoading = false;
        notifyListeners();
      },
    );
  }

  void clearScriptures() {
    _scriptures = [];
    _scriptureError = "";
    _scriptureLoading = false;
    notifyListeners();
  }



  bool _blockUserLoading = false;
  bool get blockUserLoading => _blockUserLoading;
  String _blockUserError = "";
  String get blockUserError => _blockUserError;
  String _blockUserSuccessMessage = "";
  String get blockUserSuccessMessage => _blockUserSuccessMessage;



  Future<void> blockUser(int inboxId) async {
    _blockUserLoading = true;
    _blockUserError = "";
    _blockUserSuccessMessage = "";
    notifyListeners();
    final result = await messageRepository.blockChat(inboxId);

    result.fold(
      (failure) {
        _blockUserError = failure.message;
        _blockUserLoading = false;
        notifyListeners();
      },
      (successMessage) {
        _isBlocked = true;
        _blockUserSuccessMessage = successMessage;
        _blockUserLoading = false;
        notifyListeners();
      },
    );
  }

















}


