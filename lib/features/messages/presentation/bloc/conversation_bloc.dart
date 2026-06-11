import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:chat_user/core/networking/error/api_exception.dart';
import 'package:chat_user/core/networking/network_info/network_info.dart';
import 'package:chat_user/core/services/auth_service.dart';
import 'package:chat_user/core/services/error_display_service.dart';
import 'package:chat_user/core/services/socket_service.dart';
import 'package:chat_user/core/services/user_presence.dart';
import 'package:chat_user/features/messages/data/datasources/presence_remote_data_source.dart';
import 'package:chat_user/features/messages/data/models/send_message_request.dart';
import 'package:chat_user/features/messages/domain/entities/message_entity.dart';
import 'package:chat_user/features/messages/domain/repositories/message_repository.dart';
import 'package:chat_user/features/messages/presentation/bloc/conversation_event.dart';
import 'package:chat_user/features/messages/presentation/bloc/conversation_state.dart';

class ConversationBloc extends Bloc<ConversationEvent, ConversationState> {
  final String chatId;
  final String? otherUserId;
  final MessageRepository messageRepository;
  final PresenceRemoteDataSource presenceRemoteDataSource;
  final SocketService socketService;
  final AuthService authService;
  final ErrorDisplayService errorDisplayService;
  final NetworkInfo networkInfo;

  StreamSubscription<Map<String, dynamic>>? _messageSub;
  StreamSubscription<bool>? _connectivitySub;
  StreamSubscription<UserPresence>? _presenceSub;

  String _currentUserId = '';

  /// Exposed so the UI can determine whether a message belongs to the current user.
  String get currentUserId => _currentUserId;

  /// The oldest message currently loaded — used as the pagination cursor.
  MessageEntity? _cursor;

  ConversationBloc({
    required this.chatId,
    this.otherUserId,
    required this.messageRepository,
    required this.presenceRemoteDataSource,
    required this.socketService,
    required this.authService,
    required this.errorDisplayService,
    required this.networkInfo,
  }) : super(const ConversationState.initial()) {
    on<LoadMessagesEvent>(_onLoadMessages);
    on<LoadMoreMessagesEvent>(_onLoadMoreMessages);
    on<SendMessageEvent>(_onSendMessage);
    on<SendImageEvent>(_onSendImage);
    on<ReceiveMessageEvent>(_onReceiveMessage);
    on<EditMessageEvent>(_onEditMessage);
    on<DeleteMessageEvent>(_onDeleteMessage);
    on<ConnectivityChangedConversationEvent>(_onConnectivityChanged);
    on<PresenceUpdatedEvent>(_onPresenceUpdated);
  }

  // ---------------------------------------------------------------------------
  // Load messages
  // ---------------------------------------------------------------------------

  Future<void> _onLoadMessages(
    LoadMessagesEvent event,
    Emitter<ConversationState> emit,
  ) async {
    emit(const ConversationState.loading());
    try {
      final user = await authService.getCurrentUser();
      _currentUserId = user?.id ?? '';

      // API returns newest-first; keep that order — ListView uses reverse: true.
      final messages = await messageRepository.getMessages(event.chatId);
      _cursor = messages.isNotEmpty ? messages.last : null;

      emit(ConversationState.loaded(
        messages: messages,
        chatId: event.chatId,
        currentUserId: _currentUserId,
        hasMore: messages.length >= 50,
      ));

      // Join socket room.
      socketService.joinChat(event.chatId);

      // Mark all messages as read (best-effort — never fails the load).
      // The backend will emit unread_count_update with count=0 back via socket.
      messageRepository.markAllRead(event.chatId).catchError((_) {});

      // Subscribe to incoming messages.
      _messageSub?.cancel();
      _messageSub = socketService.messageStream.listen((data) {
        final incomingChatId = data['chatId']?.toString() ?? '';
        if (incomingChatId != event.chatId) return;
        final msg = _parseSocketMessage(data);
        if (msg != null) add(ConversationEvent.receiveMessage(message: msg));
      });

      // Subscribe to connectivity changes once (??= prevents duplicate subs).
      _connectivitySub ??= networkInfo.onConnectivityChanged.listen(
        (isConnected) => add(
          ConversationEvent.connectivityChanged(isConnected: isConnected),
        ),
      );

      // Presence (1-1 chats only).
      if (otherUserId != null) {
        _presenceSub ??= socketService.presenceStream
            .where((p) => p.userId == otherUserId)
            .listen((p) {
          add(ConversationEvent.presenceUpdated(
            isOnline: p.online,
            lastSeen: p.lastSeen,
          ));
        });
        _fetchInitialPresence(otherUserId!).catchError((_) {});
      }
    } catch (e) {
      _handleError(e, emit);
    }
  }

  // ---------------------------------------------------------------------------
  // Connectivity change
  // ---------------------------------------------------------------------------

  Future<void> _onConnectivityChanged(
    ConnectivityChangedConversationEvent event,
    Emitter<ConversationState> emit,
  ) async {
    if (event.isConnected) {
      final current = state;
      if (current is! ConversationLoaded) {
        // Not loaded yet — do a normal first load.
        add(ConversationEvent.loadMessages(chatId: chatId));
        return;
      }
      // Already showing messages — silently refetch without touching the state.
      try {
        final messages = await messageRepository.getMessages(chatId);
        _cursor = messages.isNotEmpty ? messages.last : null;
        emit(current.copyWith(messages: messages, isOffline: false));
      } catch (_) {
        // Ignore — user already sees cached messages.
      }
    } else {
      final current = state;
      if (current is ConversationLoaded) {
        emit(current.copyWith(isOffline: true));
      }
    }
  }

  // ---------------------------------------------------------------------------
  // Presence
  // ---------------------------------------------------------------------------

  Future<void> _fetchInitialPresence(String userId) async {
    final isOnline = await presenceRemoteDataSource.getPresenceStatus(userId);
    DateTime? lastSeen;
    if (!isOnline) {
      lastSeen = await presenceRemoteDataSource.getLastSeen(userId);
    }
    add(ConversationEvent.presenceUpdated(isOnline: isOnline, lastSeen: lastSeen));
  }

  void _onPresenceUpdated(
    PresenceUpdatedEvent event,
    Emitter<ConversationState> emit,
  ) {
    final current = state;
    if (current is! ConversationLoaded) return;
    emit(current.copyWith(
      isOtherOnline: event.isOnline,
      otherLastSeen: event.lastSeen,
    ));
  }

  // ---------------------------------------------------------------------------
  // Load more (pagination)
  // ---------------------------------------------------------------------------

  Future<void> _onLoadMoreMessages(
    LoadMoreMessagesEvent event,
    Emitter<ConversationState> emit,
  ) async {
    final current = state;
    if (current is! ConversationLoaded) return;
    if (current.isLoadingMore || !current.hasMore || _cursor == null) return;

    emit(current.copyWith(isLoadingMore: true));
    try {
      final older = await messageRepository.getMessages(
        current.chatId,
        cursorId: _cursor!.id,
        cursorCreatedAt: _cursor!.createdAt,
      );
      if (older.isNotEmpty) _cursor = older.last;

      emit(current.copyWith(
        messages: [...current.messages, ...older],
        isLoadingMore: false,
        hasMore: older.length >= 50,
      ));
    } catch (e) {
      emit(current.copyWith(isLoadingMore: false));
      errorDisplayService.showError(e);
    }
  }

  // ---------------------------------------------------------------------------
  // Send message (optimistic)
  // ---------------------------------------------------------------------------

  Future<void> _onSendMessage(
    SendMessageEvent event,
    Emitter<ConversationState> emit,
  ) async {
    final current = state;
    if (current is! ConversationLoaded) return;

    final tempId = 'temp_${DateTime.now().millisecondsSinceEpoch}';

    MessageEntity? replyTo;
    if (event.replyToId != null) {
      try {
        replyTo = current.messages.firstWhere((m) => m.id == event.replyToId);
      } catch (_) {}
    }

    final optimistic = MessageEntity(
      id: tempId,
      chatId: current.chatId,
      senderId: _currentUserId,
      content: event.content,
      type: event.type,
      replyToId: event.replyToId,
      replyTo: replyTo,
      createdAt: DateTime.now().toIso8601String(),
    );

    emit(current.copyWith(messages: [optimistic, ...current.messages]));

    try {
      final sent = await messageRepository.sendMessage(
        SendMessageRequest(
          chatId: current.chatId,
          content: event.content,
          type: event.type,
          replyToId: event.replyToId,
        ),
      );

      final updated = current.messages.where((m) => m.id != tempId).toList();
      emit(current.copyWith(messages: [sent, ...updated]));
    } catch (e) {
      emit(current.copyWith(
        messages: current.messages.where((m) => m.id != tempId).toList(),
      ));
      errorDisplayService.showError(e);
    }
  }

  // ---------------------------------------------------------------------------
  // Send image (upload then send as type='image')
  // ---------------------------------------------------------------------------

  Future<void> _onSendImage(
    SendImageEvent event,
    Emitter<ConversationState> emit,
  ) async {
    final current = state;
    if (current is! ConversationLoaded) return;

    final tempId = 'temp_img_${DateTime.now().millisecondsSinceEpoch}';

    final optimistic = MessageEntity(
      id: tempId,
      chatId: current.chatId,
      senderId: _currentUserId,
      content: event.filePath,
      type: 'image',
      replyToId: event.replyToId,
      createdAt: DateTime.now().toIso8601String(),
    );

    emit(current.copyWith(messages: [optimistic, ...current.messages]));

    try {
      final url = await messageRepository.uploadFile(event.filePath);
      final sent = await messageRepository.sendMessage(
        SendMessageRequest(
          chatId: current.chatId,
          content: url,
          type: 'image',
          replyToId: event.replyToId,
        ),
      );
      final updated = current.messages.where((m) => m.id != tempId).toList();
      emit(current.copyWith(messages: [sent, ...updated]));
    } catch (e) {
      emit(current.copyWith(
        messages: current.messages.where((m) => m.id != tempId).toList(),
      ));
      errorDisplayService.showError(e);
    }
  }

  // ---------------------------------------------------------------------------
  // Receive socket message
  // ---------------------------------------------------------------------------

  void _onReceiveMessage(
    ReceiveMessageEvent event,
    Emitter<ConversationState> emit,
  ) {
    final current = state;
    if (current is! ConversationLoaded) return;

    // Deduplicate.
    if (current.messages.any((m) => m.id == event.message.id)) return;

    emit(current.copyWith(
      messages: [event.message, ...current.messages],
    ));
  }

  // ---------------------------------------------------------------------------
  // Edit message
  // ---------------------------------------------------------------------------

  Future<void> _onEditMessage(
    EditMessageEvent event,
    Emitter<ConversationState> emit,
  ) async {
    final current = state;
    if (current is! ConversationLoaded) return;
    try {
      final updated = await messageRepository.editMessage(
        event.messageId,
        event.content,
      );
      emit(current.copyWith(
        messages: current.messages
            .map((m) => m.id == event.messageId ? updated : m)
            .toList(),
      ));
    } catch (e) {
      errorDisplayService.showError(e);
    }
  }

  // ---------------------------------------------------------------------------
  // Delete message
  // ---------------------------------------------------------------------------

  Future<void> _onDeleteMessage(
    DeleteMessageEvent event,
    Emitter<ConversationState> emit,
  ) async {
    final current = state;
    if (current is! ConversationLoaded) return;
    try {
      await messageRepository.deleteMessage(event.messageId);
      emit(current.copyWith(
        messages: current.messages.where((m) => m.id != event.messageId).toList(),
      ));
    } catch (e) {
      errorDisplayService.showError(e);
    }
  }

  // ---------------------------------------------------------------------------
  // Helpers
  // ---------------------------------------------------------------------------

  MessageEntity? _parseSocketMessage(Map<String, dynamic> data) {
    try {
      final replyToId = data['replyToId']?.toString();
      final replyToContent = data['replyToContent']?.toString();
      MessageEntity? replyTo;
      if (replyToId != null && replyToContent != null) {
        replyTo = MessageEntity(
          id: replyToId,
          chatId: data['chatId']?.toString() ?? '',
          senderId: data['replyToSenderId']?.toString() ?? '',
          content: replyToContent,
          type: data['replyToType']?.toString() ?? 'text',
        );
      }
      return MessageEntity(
        id: data['id']?.toString() ?? '',
        chatId: data['chatId']?.toString() ?? '',
        senderId: data['senderId']?.toString() ?? '',
        content: data['content']?.toString() ?? '',
        type: data['type']?.toString() ?? 'text',
        replyToId: replyToId,
        replyTo: replyTo,
        createdAt: data['createdAt']?.toString(),
        editedAt: data['editedAt']?.toString(),
        deletedAt: data['deletedAt']?.toString(),
      );
    } catch (_) {
      return null;
    }
  }

  void _handleError(dynamic error, Emitter<ConversationState> emit) {
    errorDisplayService.showError(error);
    final msg = error is ApiException ? error.message : error.toString();
    emit(ConversationState.error(message: msg));
  }

  @override
  Future<void> close() {
    _messageSub?.cancel();
    _connectivitySub?.cancel();
    _presenceSub?.cancel();
    socketService.leaveChat(chatId);
    return super.close();
  }
}
