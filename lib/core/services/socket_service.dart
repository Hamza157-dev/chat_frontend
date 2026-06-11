import 'dart:async';
import 'dart:developer' as dev;

import 'package:chat_user/core/constants/api_constants.dart';
import 'package:chat_user/core/services/user_presence.dart';
import 'package:socket_io_client/socket_io_client.dart' as io;

/// Event name the server uses when emitting a new message to a chat room.
const String kNewMessageEvent = 'new_message';

/// Payload for real-time unread count updates pushed by the server.
class UnreadCountEvent {
  final String chatId;
  final int unreadCount;
  const UnreadCountEvent({required this.chatId, required this.unreadCount});
}

/// Manages the Socket.io connection: authenticates with JWT, joins/leaves chat
/// rooms, and exposes server-push events as broadcast streams.
class SocketService {
  io.Socket? _socket;
  final Map<String, UserPresence> _presenceByUserId = {};

  /// Chat rooms currently joined — re-emitted to the server on every reconnect.
  final Set<String> _activeChatRooms = {};

  final _presenceController = StreamController<UserPresence>.broadcast();
  final _messageController = StreamController<Map<String, dynamic>>.broadcast();
  final _unreadCountController = StreamController<UnreadCountEvent>.broadcast();

  Stream<UserPresence> get presenceStream => _presenceController.stream;
  Stream<Map<String, dynamic>> get messageStream => _messageController.stream;
  Stream<UnreadCountEvent> get unreadCountStream => _unreadCountController.stream;

  /// Last known presence for [userId], or null if not yet received.
  UserPresence? getPresence(String userId) => _presenceByUserId[userId];

  /// Update presence from a REST response and push it to [presenceStream].
  void setPresenceFromApi(String userId, bool isOnline) {
    final presence = UserPresence(
      userId: userId,
      online: isOnline,
      lastSeen: _presenceByUserId[userId]?.lastSeen,
    );
    _presenceByUserId[userId] = presence;
    if (!_presenceController.isClosed) _presenceController.add(presence);
  }

  /// Connect to Socket.io with the given JWT access token.
  /// No-op if the socket is already connected.
  void connect(String accessToken) {
    if (_socket?.connected == true) return;

    _socket = io.io(
      ApiConstants.socketIoBaseUrl,
      io.OptionBuilder()
          .setTransports(['websocket'])
          .disableAutoConnect()
          .setAuth({'token': accessToken})
          .build(),
    );

    // ── Lifecycle ─────────────────────────────────────────────────────────────

    _socket!.on('connect', (_) {
      for (final chatId in _activeChatRooms) {
        _socket?.emit('join_chat', chatId);
      }
    });

    // ── Incoming: presence ────────────────────────────────────────────────────

    _socket!.on('user_status', (data) {
      if (data is! Map) return;
      final userId = data['userId']?.toString();
      if (userId == null) return;
      final online = data['online'] == true;
      DateTime? lastSeen;
      final raw = data['lastSeen'];
      if (raw is String) {
        lastSeen = DateTime.tryParse(raw);
      } else if (raw is DateTime) {
        lastSeen = raw;
      }
      final presence = UserPresence(userId: userId, online: online, lastSeen: lastSeen);
      _presenceByUserId[userId] = presence;
      if (!_presenceController.isClosed) _presenceController.add(presence);
    });

    // ── Incoming: new message ─────────────────────────────────────────────────

    _socket!.on(kNewMessageEvent, (data) {
      final map = _asMap(data);
      if (map != null && !_messageController.isClosed) _messageController.add(map);
    });

    // ── Incoming: unread count update ─────────────────────────────────────────

    _socket!.on('unread_count_update', (data) {
      dev.log('[socket] unread_count_update raw: $data  (${data.runtimeType})', name: 'SocketService');
      final map = _asMap(data);
      dev.log('[socket] unread_count_update map: $map', name: 'SocketService');
      if (map == null) return;
      final chatId = map['chatId']?.toString();
      final rawCount = map['unreadCount'];
      final unreadCount = rawCount is int
          ? rawCount
          : rawCount is num
              ? rawCount.toInt()
              : null;
      dev.log('[socket] unread_count_update chatId=$chatId unreadCount=$unreadCount (raw=$rawCount ${rawCount.runtimeType})', name: 'SocketService');
      if (chatId != null && unreadCount != null && !_unreadCountController.isClosed) {
        _unreadCountController.add(UnreadCountEvent(chatId: chatId, unreadCount: unreadCount));
      }
    });

    _socket!.connect();
  }

  /// Disconnect and clean up. Call on logout.
  void disconnect() {
    _socket?.disconnect();
    _socket?.dispose();
    _socket = null;
    _presenceByUserId.clear();
    _activeChatRooms.clear();
  }

  /// Join a chat room so [new_message] events are received for [chatId].
  void joinChat(String chatId) {
    _activeChatRooms.add(chatId);
    _socket?.emit('join_chat', chatId);
  }

  /// Leave a chat room. Call when navigating away from the conversation.
  void leaveChat(String chatId) {
    _activeChatRooms.remove(chatId);
    _socket?.emit('leave_chat', chatId);
  }

  bool get isConnected => _socket?.connected == true;

  /// Close all stream controllers and disconnect.
  void dispose() {
    _presenceController.close();
    _messageController.close();
    _unreadCountController.close();
    disconnect();
  }

  Map<String, dynamic>? _asMap(dynamic data) {
    if (data is Map<String, dynamic>) return data;
    if (data is Map) return Map<String, dynamic>.from(data);
    return null;
  }
}
