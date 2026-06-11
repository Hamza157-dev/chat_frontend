import 'package:chat_user/core/networking/error/api_error_type.dart';
import 'package:chat_user/core/networking/error/api_exception.dart';
import 'package:chat_user/core/networking/network_info/network_info.dart';
import 'package:chat_user/features/messages/data/datasources/message_local_data_source.dart';
import 'package:chat_user/features/messages/data/datasources/message_remote_data_source.dart';
import 'package:chat_user/features/messages/data/models/message_model.dart';
import 'package:chat_user/features/messages/data/models/send_message_request.dart';
import 'package:chat_user/features/messages/domain/entities/message_entity.dart';
import 'package:chat_user/features/messages/domain/repositories/message_repository.dart';

class MessageRepositoryImpl implements MessageRepository {
  final MessageRemoteDataSource remoteDataSource;
  final MessageLocalDataSource localDataSource;
  final NetworkInfo networkInfo;

  MessageRepositoryImpl({
    required this.remoteDataSource,
    required this.localDataSource,
    required this.networkInfo,
  });

  Future<void> _checkNetwork() async {
    if (!await networkInfo.isConnected) {
      throw const ApiException(
        type: ApiErrorType.network,
        message: 'No internet connection',
      );
    }
  }
  
  Future<T> _run<T>(Future<T> Function() operation) async {
    try {
      return await operation();
    } on ApiException {
      rethrow;
    } catch (e) {
      throw ApiException(type: ApiErrorType.unknown, message: e.toString());
    }
  }

  MessageEntity _toEntity(MessageModel m) {
    MessageEntity? replyTo;
    if (m.replyTo != null) {
      replyTo = _toEntity(m.replyTo!);
    } else if (m.replyToId != null && m.replyToContent != null) {
      replyTo = MessageEntity(
        id: m.replyToId!,
        chatId: m.chatId,
        senderId: m.replyToSenderId ?? '',
        content: m.replyToContent!,
        type: m.replyToType ?? 'text',
      );
    }
    return MessageEntity(
      id: m.id,
      chatId: m.chatId,
      senderId: m.senderId,
      content: m.content,
      type: m.type,
      replyToId: m.replyToId,
      replyTo: replyTo,
      createdAt: m.createdAt,
      editedAt: m.editedAt,
      deletedAt: m.deletedAt,
    );
  }

  @override
  Future<List<MessageEntity>> getMessages(
    String chatId, {
    int limit = 50,
    String? cursorId,
    String? cursorCreatedAt,
  }) async {
    // Only use the cache for the initial load (no cursor). Paginated loads
    // require network — if offline the bloc handles gracefully.
    final isInitialLoad = cursorId == null;

    if (!await networkInfo.isConnected) {
      if (isInitialLoad) {
        final cached = localDataSource.getCachedMessages(chatId);
        if (cached.isNotEmpty) {
          return cached
              .map((j) => _toEntity(MessageModel.fromJson(j)))
              .toList();
        }
      }
      throw const ApiException(
        type: ApiErrorType.network,
        message: 'No internet connection',
      );
    }

    return _run(() async {
      final models = await remoteDataSource.getMessages(
        chatId,
        limit: limit,
        cursorId: cursorId,
        cursorCreatedAt: cursorCreatedAt,
      );
      // Only update the cache for the first page (keeps the most recent 50).
      if (isInitialLoad) {
        await localDataSource.cacheMessages(
          chatId,
          models.map((m) => m.toJson()).toList(),
        );
      }
      return models.map(_toEntity).toList();
    });
  }

  @override
  Future<MessageEntity> sendMessage(SendMessageRequest request) async {
    await _checkNetwork();
    return _run(() async {
      final model = await remoteDataSource.sendMessage(request);
      return _toEntity(model);
    });
  }

  @override
  Future<MessageEntity> editMessage(String messageId, String content) async {
    await _checkNetwork();
    return _run(() async {
      final model = await remoteDataSource.editMessage(messageId, content);
      return _toEntity(model);
    });
  }

  @override
  Future<void> deleteMessage(String messageId) async {
    await _checkNetwork();
    return _run(() => remoteDataSource.deleteMessage(messageId));
  }

  @override
  Future<void> markAllRead(String chatId) async {
    await _checkNetwork();
    return _run(() => remoteDataSource.markAllRead(chatId));
  }

  @override
  Future<String> uploadFile(String filePath) async {
    await _checkNetwork();
    return _run(() => remoteDataSource.uploadFile(filePath));
  }
}
