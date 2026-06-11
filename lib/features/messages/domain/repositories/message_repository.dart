import 'package:chat_user/features/messages/data/models/send_message_request.dart';
import 'package:chat_user/features/messages/domain/entities/message_entity.dart';

abstract class MessageRepository {
  /// Fetch messages for [chatId]. Returns newest-first.
  /// Pass [cursorId] + [cursorCreatedAt] of the current oldest message to page older messages.
  Future<List<MessageEntity>> getMessages(
    String chatId, {
    int limit = 50,
    String? cursorId,
    String? cursorCreatedAt,
  });

  Future<MessageEntity> sendMessage(SendMessageRequest request);
  Future<MessageEntity> editMessage(String messageId, String content);
  Future<void> deleteMessage(String messageId);
  Future<void> markAllRead(String chatId);
  Future<String> uploadFile(String filePath);
}
