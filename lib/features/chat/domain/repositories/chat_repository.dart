import 'package:chat_user/features/chat/data/models/add_member_request.dart';
import 'package:chat_user/features/chat/data/models/create_chat_request.dart';
import 'package:chat_user/features/chat/data/models/create_group_chat_request.dart';
import 'package:chat_user/features/chat/data/models/remove_member_request.dart';
import 'package:chat_user/features/chat/data/models/update_chat_request.dart';
import 'package:chat_user/features/chat/domain/entities/chat_entity.dart';

abstract class ChatRepository {
  Future<ChatEntity> createChat(CreateChatRequest request);
  Future<ChatEntity> createGroupChat(CreateGroupChatRequest request);
  Future<List<ChatEntity>> getUserChats();
  Future<ChatEntity> getChatById(String chatId);
  Future<ChatEntity> updateChatInfo(UpdateChatRequest request);
  Future<void> deleteChat(String chatId);
  Future<ChatEntity> addMemberToChat(AddMemberRequest request);
  Future<void> removeMemberFromChat(RemoveMemberRequest request);
  Future<void> leaveChat(String chatId);
}
