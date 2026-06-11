import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:chat_user/features/messages/domain/entities/message_entity.dart';

part 'conversation_event.freezed.dart';

@freezed
class ConversationEvent with _$ConversationEvent {
  /// Initial load of the conversation.
  const factory ConversationEvent.loadMessages({
    required String chatId,
  }) = LoadMessagesEvent;

  /// Triggered when the user scrolls to the top — loads older messages.
  const factory ConversationEvent.loadMoreMessages() = LoadMoreMessagesEvent;

  /// The current user sends a message.
  const factory ConversationEvent.sendMessage({
    required String content,
    @Default('text') String type,
    String? replyToId,
  }) = SendMessageEvent;

  /// A new message arrives from the socket.
  const factory ConversationEvent.receiveMessage({
    required MessageEntity message,
  }) = ReceiveMessageEvent;

  /// The current user edits one of their messages.
  const factory ConversationEvent.editMessage({
    required String messageId,
    required String content,
  }) = EditMessageEvent;

  /// The current user deletes one of their messages.
  const factory ConversationEvent.deleteMessage({
    required String messageId,
  }) = DeleteMessageEvent;

  /// Fired when the device connectivity changes (online ↔ offline).
  const factory ConversationEvent.connectivityChanged({
    required bool isConnected,
  }) = ConnectivityChangedConversationEvent;

  /// Fired when the other user's presence status changes (socket or initial fetch).
  const factory ConversationEvent.presenceUpdated({
    required bool isOnline,
    DateTime? lastSeen,
  }) = PresenceUpdatedEvent;

  /// The current user picks an image to upload and send.
  const factory ConversationEvent.sendImage({
    required String filePath,
    String? replyToId,
  }) = SendImageEvent;

}
