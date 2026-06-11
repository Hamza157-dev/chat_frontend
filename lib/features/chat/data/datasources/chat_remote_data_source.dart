import 'package:chat_user/features/chat/data/models/add_member_request.dart';
import 'package:chat_user/features/chat/data/models/remove_member_request.dart';
import 'package:chat_user/features/chat/data/models/update_chat_request.dart';
import 'package:dio/dio.dart';
import 'package:chat_user/core/constants/api_constants.dart';
import 'package:chat_user/core/networking/dio_client.dart';
import 'package:chat_user/core/networking/error/error_mapper.dart';
import 'package:chat_user/features/chat/data/models/chat_model.dart';
import 'package:chat_user/features/chat/data/models/create_chat_request.dart';
import 'package:chat_user/features/chat/data/models/create_group_chat_request.dart';

abstract class ChatRemoteDataSource {
  Future<ChatModel> createChat(CreateChatRequest request);
  Future<ChatModel> createGroupChat(CreateGroupChatRequest request);
  Future<List<ChatModel>> getUserChats();
  Future<ChatModel> getChatById(String chatId);
  Future<ChatModel> updateChatInfo(UpdateChatRequest request);
  Future<void> deleteChat(String chatId);
  Future<ChatModel> addMemberToChat(AddMemberRequest request);
  Future<void> removeMemberFromChat(RemoveMemberRequest request);
  Future<void> leaveChat(String chatId);
}

class ChatRemoteDataSourceImpl implements ChatRemoteDataSource {
  final DioClient dioClient;

  ChatRemoteDataSourceImpl(this.dioClient);

  @override
  Future<ChatModel> createChat(CreateChatRequest request) async {
    try {
      final response = await dioClient.post(
        ApiEndPoints.chats,
        data: request.toJson(),
      );
      final data = response.data as Map<String, dynamic>? ?? {};
      return ChatModel.fromJson(data);
    } on DioException catch (e) {
      throw ErrorMapper.fromDio(e);
    }
  }

  @override
  Future<ChatModel> createGroupChat(CreateGroupChatRequest request) async {
    try {
      final response = await dioClient.post(
        ApiEndPoints.chatsGroup,
        data: request.toJson(),
      );
      final data = response.data as Map<String, dynamic>? ?? {};
      return ChatModel.fromJson(data);
    } on DioException catch (e) {
      throw ErrorMapper.fromDio(e);
    }
  }

  @override
  Future<List<ChatModel>> getUserChats() async {
    try {
      final response = await dioClient.get(ApiEndPoints.chats);
      final list = response.data as List<dynamic>? ?? [];
      return list
          .map(
            (e) => ChatModel.fromJson(e as Map<String, dynamic>? ?? {}),
          )
          .toList();
    } on DioException catch (e) {
      throw ErrorMapper.fromDio(e);
    }
  }

  @override
  Future<ChatModel> getChatById(String chatId) async {
    try {
      final response = await dioClient.get(ApiEndPoints.getChatById(chatId));
      final data = response.data as Map<String, dynamic>? ?? {};
      return ChatModel.fromJson(data);
    } on DioException catch (e) {
      throw ErrorMapper.fromDio(e);
    }
  }

  @override
  Future<ChatModel> updateChatInfo(
      UpdateChatRequest request,
  ) async {
    try {
      final response = await dioClient.put(
        ApiEndPoints.updateChat(request.chatId),
        data: request.toJson(),
      );
      final data = response.data as Map<String, dynamic>? ?? {};
      return ChatModel.fromJson(data);
    } on DioException catch (e) {
      throw ErrorMapper.fromDio(e);
    }
  }

  @override
  Future<void> deleteChat(String chatId) async {
    try {
      await dioClient.delete(ApiEndPoints.deleteChat(chatId));
    } on DioException catch (e) {
      throw ErrorMapper.fromDio(e);
    }
  }

  @override
  Future<ChatModel> addMemberToChat(
    AddMemberRequest request,
  ) async {
    try {
      final response = await dioClient.post(
        ApiEndPoints.chatMembers(request.chatId),
        data: request.toJson(),
      );
      final data = response.data as Map<String, dynamic>? ?? {};
      return ChatModel.fromJson(data);
    } on DioException catch (e) {
      throw ErrorMapper.fromDio(e);
    }
  }

  @override
  Future<void> removeMemberFromChat(RemoveMemberRequest request) async {
    try {
      await dioClient.delete(ApiEndPoints.chatMember(request.chatId, request.userId));
    } on DioException catch (e) {
      throw ErrorMapper.fromDio(e);
    }
  }

  @override
  Future<void> leaveChat(String chatId) async {
    try {
      await dioClient.post(ApiEndPoints.chatLeave(chatId));
    } on DioException catch (e) {
      throw ErrorMapper.fromDio(e);
    }
  }
}
