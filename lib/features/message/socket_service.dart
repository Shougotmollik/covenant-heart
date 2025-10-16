import 'dart:async';
import 'dart:convert';
import 'dart:developer';

import 'package:christian_dating_app/core/constants/credential.dart';
import 'package:web_socket_channel/web_socket_channel.dart';

class SocketService {
  WebSocketChannel? _channel;
  StreamController<dynamic>? _socketResponse;

  Stream<dynamic> get socketResponse {
    _socketResponse ??= StreamController<dynamic>.broadcast();
    return _socketResponse!.stream;
  }

  void connect(String token) {
    disconnect();
    if (_socketResponse == null || _socketResponse!.isClosed) {
      _socketResponse = StreamController<dynamic>.broadcast();
    }
    final uri = Uri.parse('${AppCredentials.ws}ws/chat/socket/?token=$token');
    _channel = WebSocketChannel.connect(uri);

    _channel!.stream.listen(
      (message) {
        log("WebSocket message: $message");
        _socketResponse!.add(jsonDecode(message));
      },
      onError: (socketError) {
        _socketResponse!.add(socketError);
      },
      onDone: () {
        disconnect();
      },
      cancelOnError: true,
    );
  }

  void sendEvent(String type, String inboxID) {
    if (_channel != null) {
      final message = {'type': type, 'inbox_id': inboxID};
      _channel!.sink.add(jsonEncode(message));
    }
  }

  void sendMessage(String text, int inboxId, String type) {
    if (_channel != null) {
      final message = {
        "type": "chat.message",
        "inbox_id": inboxId,
        "text": text,
        "message_type": type,
      };
      _channel!.sink.add(jsonEncode(message));
    }
  }

  void disconnect() {
    _channel?.sink.close();
    _socketResponse?.close();
  }
}
