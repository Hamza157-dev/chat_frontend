import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:chat_user/core/networking/error/api_exception.dart';
import 'package:chat_user/core/networking/network_info/network_info.dart';
import 'package:chat_user/core/services/error_display_service.dart';
import 'package:chat_user/core/services/socket_service.dart';
import 'package:chat_user/features/chat/domain/entities/last_message.dart';
import 'package:chat_user/features/chat/data/models/add_member_request.dart';
import 'package:chat_user/features/chat/data/models/create_chat_request.dart';
import 'package:chat_user/features/chat/data/models/create_group_chat_request.dart';
import 'package:chat_user/features/chat/data/models/remove_member_request.dart';
import 'package:chat_user/features/chat/data/models/update_chat_request.dart';
import 'package:chat_user/features/chat/domain/repositories/chat_repository.dart';
import 'package:chat_user/features/chat/presentation/bloc/chat_event.dart';
import 'package:chat_user/features/chat/presentation/bloc/chat_state.dart';

class ChatBloc extends Bloc<ChatEvent, ChatState> {
  final ChatRepository chatRepository;
  final ErrorDisplayService errorDisplayService;
  final NetworkInfo networkInfo;
  final SocketService socketService;

  StreamSubscription<bool>? _connectivitySub;
  StreamSubscription<UnreadCountEvent>? _unreadCountSub;
  StreamSubscription<Map<String, dynamic>>? _messageSub;

  ChatBloc({
    required this.chatRepository,
    required this.errorDisplayService,
    required this.networkInfo,
    required this.socketService,
  }) : super(const ChatState.initial()) {
    on<GetUserChatsEvent>(_onGetUserChats);
    on<CreateChatEvent>(_onCreateChat);
    on<CreateGroupChatEvent>(_onCreateGroupChat);
    on<GetChatByIdEvent>(_onGetChatById);
    on<UpdateChatInfoEvent>(_onUpdateChatInfo);
    on<DeleteChatEvent>(_onDeleteChat);
    on<AddMemberToChatEvent>(_onAddMemberToChat);
    on<RemoveMemberFromChatEvent>(_onRemoveMemberFromChat);
    on<LeaveChatEvent>(_onLeaveChat);
    on<ConnectivityChangedChatEvent>(_onConnectivityChanged);
    on<UnreadCountUpdatedEvent>(_onUnreadCountUpdated);
    on<NewMessageReceivedEvent>(_onNewMessageReceived);
  }

  Future<void> _onGetUserChats(
    GetUserChatsEvent event,
    Emitter<ChatState> emit,
  ) async {
    emit(const ChatState.loading());
    try {
      final chats = await chatRepository.getUserChats();
      emit(ChatState.chatsLoaded(chats: chats));

      // Subscribe to connectivity changes once (??= prevents duplicate subs).
      _connectivitySub ??= networkInfo.onConnectivityChanged.listen(
        (isConnected) =>
            add(ChatEvent.connectivityChanged(isConnected: isConnected)),
      );

      // Subscribe to real-time unread count updates once.
      _unreadCountSub ??= socketService.unreadCountStream.listen(
        (event) => add(ChatEvent.unreadCountUpdated(
          chatId: event.chatId,
          unreadCount: event.unreadCount,
        )),
      );

      // Subscribe to incoming messages to update lastMessage + re-sort once.
      _messageSub ??= socketService.messageStream.listen((data) {
        final chatId = data['chatId']?.toString() ?? '';
        if (chatId.isEmpty) return;
        add(ChatEvent.newMessageReceived(
          chatId: chatId,
          content: data['content']?.toString() ?? '',
          type: data['type']?.toString() ?? 'text',
          senderId: data['senderId']?.toString() ?? '',
          createdAt: data['createdAt']?.toString() ?? '',
        ));
      });
    } catch (e) {
      _handleError(e, emit);
    }
  }

  void _onConnectivityChanged(
    ConnectivityChangedChatEvent event,
    Emitter<ChatState> emit,
  ) {
    if (event.isConnected) {
      // Back online — silently re-fetch fresh data.
      add(const ChatEvent.getUserChats());
    } else {
      // Went offline — flag the loaded state so the UI can show the banner.
      final current = state;
      if (current is ChatsLoaded) {
        emit(current.copyWith(isOffline: true));
      }
    }
  }

  Future<void> _onCreateChat(
    CreateChatEvent event,
    Emitter<ChatState> emit,
  ) async {
    emit(const ChatState.loading());
    try {
      final chat = await chatRepository.createChat(
        CreateChatRequest(otherUserPhone: event.otherUserPhone),
      );
      emit(ChatState.chatCreated(chat: chat));
    } catch (e) {
      _handleError(e, emit);
    }
  }

  Future<void> _onCreateGroupChat(
    CreateGroupChatEvent event,
    Emitter<ChatState> emit,
  ) async {
    emit(const ChatState.loading());
    try {
      final chat = await chatRepository.createGroupChat(
        CreateGroupChatRequest(
          name: event.name,
          memberIds: event.memberIds,
        ),
      );
      emit(ChatState.chatCreated(chat: chat));
    } catch (e) {
      _handleError(e, emit);
    }
  }

  Future<void> _onGetChatById(
    GetChatByIdEvent event,
    Emitter<ChatState> emit,
  ) async {
    emit(const ChatState.loading());
    try {
      final chat = await chatRepository.getChatById(event.chatId);
      emit(ChatState.chatLoaded(chat: chat));
    } catch (e) {
      _handleError(e, emit);
    }
  }

  Future<void> _onUpdateChatInfo(
    UpdateChatInfoEvent event,
    Emitter<ChatState> emit,
  ) async {
    emit(const ChatState.loading());
    try {
      final chat = await chatRepository.updateChatInfo(
        UpdateChatRequest(
          chatId: event.chatId,
          name: event.name,
        ),
      );
      emit(ChatState.chatUpdated(chat: chat));
    } catch (e) {
      _handleError(e, emit);
    }
  }

  Future<void> _onDeleteChat(
    DeleteChatEvent event,
    Emitter<ChatState> emit,
  ) async {
    emit(const ChatState.loading());
    try {
      await chatRepository.deleteChat(event.chatId);
      emit(const ChatState.chatDeleted());
    } catch (e) {
      _handleError(e, emit);
    }
  }

  Future<void> _onAddMemberToChat(
    AddMemberToChatEvent event,
    Emitter<ChatState> emit,
  ) async {
    emit(const ChatState.loading());
    try {
      final chat = await chatRepository.addMemberToChat(
        AddMemberRequest(
          userId: event.userId,
          chatId: event.chatId,
        ),
      );
      emit(ChatState.memberAdded(chat: chat));
    } catch (e) {
      _handleError(e, emit);
    }
  }

  Future<void> _onRemoveMemberFromChat(
    RemoveMemberFromChatEvent event,
    Emitter<ChatState> emit,
  ) async {
    emit(const ChatState.loading());
    try {
      await chatRepository.removeMemberFromChat(
        RemoveMemberRequest(
          userId: event.userId,
          chatId: event.chatId,
        ),
      );
      emit(const ChatState.memberRemoved());
    } catch (e) {
      _handleError(e, emit);
    }
  }

  Future<void> _onLeaveChat(
    LeaveChatEvent event,
    Emitter<ChatState> emit,
  ) async {
    emit(const ChatState.loading());
    try {
      await chatRepository.leaveChat(event.chatId);
      emit(const ChatState.leftChat());
    } catch (e) {
      _handleError(e, emit);
    }
  }

  void _onUnreadCountUpdated(
    UnreadCountUpdatedEvent event,
    Emitter<ChatState> emit,
  ) {
    final current = state;
    if (current is! ChatsLoaded) return;
    final updated = current.chats.map((chat) {
      return chat.id == event.chatId
          ? chat.copyWith(unreadCount: event.unreadCount)
          : chat;
    }).toList();
    emit(current.copyWith(chats: updated));
  }

  void _onNewMessageReceived(
    NewMessageReceivedEvent event,
    Emitter<ChatState> emit,
  ) {
    final current = state;
    if (current is! ChatsLoaded) return;

    final updated = current.chats.map((chat) {
      if (chat.id != event.chatId) return chat;
      return chat.copyWith(
        lastMessage: LastMessage(
          id: '',
          content: event.content,
          type: event.type,
          senderId: event.senderId,
          createdAt: event.createdAt,
        ),
      );
    }).toList();

    // Re-sort: chats with the newest lastMessage first.
    updated.sort((a, b) {
      final at = a.lastMessage?.createdAt;
      final bt = b.lastMessage?.createdAt;
      if (at == null && bt == null) return 0;
      if (at == null) return 1;
      if (bt == null) return -1;
      return bt.compareTo(at);
    });

    emit(current.copyWith(chats: updated));
  }

  void _handleError(dynamic error, Emitter<ChatState> emit) {
    errorDisplayService.showError(error);
    final message = error is ApiException ? error.message : error.toString();
    emit(ChatState.error(message: message));
  }

  @override
  Future<void> close() {
    _connectivitySub?.cancel();
    _unreadCountSub?.cancel();
    _messageSub?.cancel();
    return super.close();
  }
}
