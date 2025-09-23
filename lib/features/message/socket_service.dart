
import 'package:christian_dating_app/core/constants/credential.dart';
import 'package:web_socket_channel/web_socket_channel.dart';

class SocketService {
  WebSocketChannel? _channel;

  void connect(String token) {
    final uri = Uri.parse('${AppCredentials.ws}ws/chat/socket/?token=$token');
    _channel = WebSocketChannel.connect(uri);
  }

  void disconnect() {
    _channel?.sink.close();
  }

  Stream? get stream => _channel?.stream;

  void sendMessage(String message) {
    _channel?.sink.add(message);
  }
}
