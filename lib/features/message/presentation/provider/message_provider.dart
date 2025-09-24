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
        _messages = messages.reversed.toList();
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
      log("message: ${message.toString()}");
      if (message["type"] == "chat.message") {
        try {
          log("message: ${message["data"]}");
          final newMessage = Message.fromJson(message["data"]);
          if (_messages.any((element) => element.id == newMessage.id)) return;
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

}


