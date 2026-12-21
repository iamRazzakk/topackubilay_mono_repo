import 'dart:async';

import 'package:get/get.dart';
import 'package:socket_io_client/socket_io_client.dart' as io;

import '../config/app_config.dart';
import '../network/api_response.dart';

/// Socket.IO on the API origin, exposed as typed broadcast streams.
class SocketService extends GetxService {
  io.Socket? _socket;
  final Set<String> _joinedConversations = {};
  final RxBool isConnected = false.obs;

  final _messageNew = StreamController<JsonMap>.broadcast();
  final _messageRead = StreamController<JsonMap>.broadcast();
  final _quotationUpdated = StreamController<JsonMap>.broadcast();
  final _typing = StreamController<JsonMap>.broadcast();
  final _jobUpdated = StreamController<JsonMap>.broadcast();
  final _notificationNew = StreamController<JsonMap>.broadcast();

  /// `{ conversationId, message }`
  Stream<JsonMap> get onMessageNew => _messageNew.stream;

  /// `{ conversationId, side, readAt }`
  Stream<JsonMap> get onMessageRead => _messageRead.stream;

  /// `{ conversationId, quotation }`
  Stream<JsonMap> get onQuotationUpdated => _quotationUpdated.stream;

  /// `{ conversationId, userId, isTyping }`
  Stream<JsonMap> get onTyping => _typing.stream;

  /// `{ job }` or `{ jobId, status }`
  Stream<JsonMap> get onJobUpdated => _jobUpdated.stream;

  /// `{ notification }`
  Stream<JsonMap> get onNotificationNew => _notificationNew.stream;

  void connect(String token) {
    final existing = _socket;
    if (existing != null) {
      existing.auth = {'token': token};
      if (!existing.connected) existing.connect();
      return;
    }
    final socket = io.io(
      AppConfig.socketOrigin,
      io.OptionBuilder().setTransports(['websocket']).setAuth({'token': token}).disableAutoConnect().enableReconnection().build(),
    );
    socket.onConnect((_) {
      isConnected.value = true;
      for (final id in _joinedConversations) {
        socket.emit('conversation:join', {'conversationId': id});
      }
    });
    socket.onDisconnect((_) => isConnected.value = false);
    socket.on('message:new', (data) => _messageNew.add(asMap(data)));
    socket.on('message:read', (data) => _messageRead.add(asMap(data)));
    socket.on('quotation:updated', (data) => _quotationUpdated.add(asMap(data)));
    socket.on('conversation:typing', (data) => _typing.add(asMap(data)));
    socket.on('job:updated', (data) => _jobUpdated.add(asMap(data)));
    socket.on('notification:new', (data) => _notificationNew.add(asMap(data)));
    _socket = socket..connect();
  }

  void disconnect() {
    _joinedConversations.clear();
    _socket?.dispose();
    _socket = null;
    isConnected.value = false;
  }

  void joinConversation(String conversationId) {
    _joinedConversations.add(conversationId);
    _socket?.emit('conversation:join', {'conversationId': conversationId});
  }

  void leaveConversation(String conversationId) {
    _joinedConversations.remove(conversationId);
    _socket?.emit('conversation:leave', {'conversationId': conversationId});
  }

  void sendTyping(String conversationId, {required bool isTyping}) =>
      _socket?.emit('conversation:typing', {'conversationId': conversationId, 'isTyping': isTyping});

  @override
  void onClose() {
    disconnect();
    for (final controller in [_messageNew, _messageRead, _quotationUpdated, _typing, _jobUpdated, _notificationNew]) {
      controller.close();
    }
    super.onClose();
  }
}
