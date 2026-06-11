import 'package:chat_user/core/constants/api_constants.dart';
import 'package:chat_user/core/networking/dio_client.dart';
import 'package:chat_user/core/networking/error/error_mapper.dart';
import 'package:chat_user/features/messages/data/models/message_model.dart';
import 'package:chat_user/features/messages/data/models/send_message_request.dart';
import 'package:dio/dio.dart';

abstract class MessageRemoteDataSource {
  Future<List<MessageModel>> getMessages(
    String chatId, {
    int limit = 50,
    String? cursorId,
    String? cursorCreatedAt,
  });
  Future<MessageModel> sendMessage(SendMessageRequest request);
  Future<MessageModel> editMessage(String messageId, String content);
  Future<void> deleteMessage(String messageId);
  Future<void> markAllRead(String chatId);
  Future<String> uploadFile(String filePath);
}

class MessageRemoteDataSourceImpl implements MessageRemoteDataSource {
  final DioClient dioClient;

  MessageRemoteDataSourceImpl(this.dioClient);

  @override
  Future<List<MessageModel>> getMessages(
    String chatId, {
    int limit = 50,
    String? cursorId,
    String? cursorCreatedAt,
  }) async {
    try {
      final query = <String, dynamic>{'limit': limit};
      if (cursorId != null && cursorCreatedAt != null) {
        query['cursor[id]'] = cursorId;
        query['cursor[createdAt]'] = cursorCreatedAt;
      }
      final response = await dioClient.get(
        ApiEndPoints.messagesByChat(chatId),
        queryParameters: query,
      );
      final list = response.data as List<dynamic>? ?? [];
      return list
          .map((e) => MessageModel.fromJson(e as Map<String, dynamic>))
          .toList();
    } on DioException catch (e) {
      throw ErrorMapper.fromDio(e);
    }
  }

  @override
  Future<MessageModel> sendMessage(SendMessageRequest request) async {
    try {
      final response = await dioClient.post(
        ApiEndPoints.messages,
        data: request.toJson(),
      );
      return MessageModel.fromJson(response.data as Map<String, dynamic>);
    } on DioException catch (e) {
      throw ErrorMapper.fromDio(e);
    }
  }

  @override
  Future<MessageModel> editMessage(String messageId, String content) async {
    try {
      final response = await dioClient.put(
        ApiEndPoints.messageById(messageId),
        data: {'content': content},
      );
      final data = response.data as Map<String, dynamic>? ?? {};
      return MessageModel.fromJson(data);
    } on DioException catch (e) {
      throw ErrorMapper.fromDio(e);
    }
  }

  @override
  Future<void> deleteMessage(String messageId) async {
    try {
      await dioClient.delete(ApiEndPoints.messageById(messageId));
    } on DioException catch (e) {
      throw ErrorMapper.fromDio(e);
    }
  }

  @override
  Future<void> markAllRead(String chatId) async {
    try {
      await dioClient.post(ApiEndPoints.messagesReadAll(chatId));
    } on DioException catch (e) {
      throw ErrorMapper.fromDio(e);
    }
  }

  @override
  Future<String> uploadFile(String filePath) async {
    try {
      final formData = FormData.fromMap({
        'file': await MultipartFile.fromFile(filePath),
      });
      final response = await dioClient.post(
        ApiEndPoints.filesUpload,
        data: formData,
      );
      final data = response.data as Map<String, dynamic>;
      return data['url']?.toString() ?? data['fileUrl']?.toString() ?? '';
    } on DioException catch (e) {
      throw ErrorMapper.fromDio(e);
    }
  }
}
