import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:chat_user/features/chat/domain/entities/chat_entity.dart';

part 'chat_state.freezed.dart';

@freezed
class ChatState with _$ChatState {
  const factory ChatState.initial() = ChatInitial;

  const factory ChatState.loading() = ChatLoading;

  const factory ChatState.chatsLoaded({
    required List<ChatEntity> chats,
    @Default(false) bool isOffline,
  }) = ChatsLoaded;

  const factory ChatState.chatLoaded({required ChatEntity chat}) = ChatLoaded;

  const factory ChatState.chatCreated({required ChatEntity chat}) = ChatCreated;

  const factory ChatState.chatUpdated({required ChatEntity chat}) = ChatUpdated;

  const factory ChatState.chatDeleted() = ChatDeleted;

  const factory ChatState.memberAdded({required ChatEntity chat}) = MemberAdded;

  const factory ChatState.memberRemoved() = MemberRemoved;

  const factory ChatState.leftChat() = LeftChat;

  const factory ChatState.error({required String message}) = ChatError;

  const factory ChatState.success({String? message}) = ChatSuccess;
}
