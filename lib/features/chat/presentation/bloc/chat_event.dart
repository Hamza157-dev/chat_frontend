import 'package:freezed_annotation/freezed_annotation.dart';

part 'chat_event.freezed.dart';

@freezed
class ChatEvent with _$ChatEvent {
  const factory ChatEvent.getUserChats() = GetUserChatsEvent;

  const factory ChatEvent.createChat({
    required String otherUserPhone,
  }) = CreateChatEvent;

  const factory ChatEvent.createGroupChat({
    required String name,
    required List<String> memberIds,
  }) = CreateGroupChatEvent;

  const factory ChatEvent.getChatById({
    required String chatId,
  }) = GetChatByIdEvent;

  const factory ChatEvent.updateChatInfo({
    required String chatId,
    required String name,
  }) = UpdateChatInfoEvent;

  const factory ChatEvent.deleteChat({
    required String chatId,
  }) = DeleteChatEvent;

  const factory ChatEvent.addMemberToChat({
    required String chatId,
    required String userId,
  }) = AddMemberToChatEvent;

  const factory ChatEvent.removeMemberFromChat({
    required String chatId,
    required String userId,
  }) = RemoveMemberFromChatEvent;

  const factory ChatEvent.leaveChat({
    required String chatId,
  }) = LeaveChatEvent;

  /// Fired when the device connectivity changes (online ↔ offline).
  const factory ChatEvent.connectivityChanged({
    required bool isConnected,
  }) = ConnectivityChangedChatEvent;

  /// Fired when the server pushes a real-time unread count update.
  const factory ChatEvent.unreadCountUpdated({
    required String chatId,
    required int unreadCount,
  }) = UnreadCountUpdatedEvent;

  /// Fired when a new message arrives via socket — used to update lastMessage
  /// and re-sort the chat list without a network call.
  const factory ChatEvent.newMessageReceived({
    required String chatId,
    required String content,
    required String type,
    required String senderId,
    required String createdAt,
  }) = NewMessageReceivedEvent;
}
