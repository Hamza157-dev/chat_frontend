import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:chat_user/features/messages/domain/entities/message_entity.dart';

part 'conversation_state.freezed.dart';

@freezed
class ConversationState with _$ConversationState {
  const factory ConversationState.initial() = ConversationInitial;

  const factory ConversationState.loading() = ConversationLoading;

  const factory ConversationState.loaded({
    required List<MessageEntity> messages,
    required String chatId,
    required String currentUserId,
    @Default(false) bool isLoadingMore,
    @Default(true) bool hasMore,
    @Default(false) bool isOffline,
    /// Presence of the other user (non-group chats only).
    @Default(false) bool isOtherOnline,
    DateTime? otherLastSeen,
  }) = ConversationLoaded;

  const factory ConversationState.error({
    required String message,
  }) = ConversationError;
}
