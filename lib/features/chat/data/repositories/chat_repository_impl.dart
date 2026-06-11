import 'package:chat_user/core/networking/error/api_error_type.dart';
import 'package:chat_user/core/networking/error/api_exception.dart';
import 'package:chat_user/core/networking/network_info/network_info.dart';
import 'package:chat_user/features/chat/data/datasources/chat_local_data_source.dart';
import 'package:chat_user/features/chat/data/datasources/chat_remote_data_source.dart';
import 'package:chat_user/features/chat/data/models/add_member_request.dart';
import 'package:chat_user/features/chat/data/models/chat_member_model.dart';
import 'package:chat_user/features/chat/data/models/chat_model.dart';
import 'package:chat_user/features/chat/data/models/create_chat_request.dart';
import 'package:chat_user/features/chat/data/models/create_group_chat_request.dart';
import 'package:chat_user/features/chat/data/models/last_message_model.dart';
import 'package:chat_user/features/chat/data/models/remove_member_request.dart';
import 'package:chat_user/features/chat/data/models/update_chat_request.dart';
import 'package:chat_user/features/chat/domain/entities/chat_entity.dart';
import 'package:chat_user/features/chat/domain/entities/chat_member.dart';
import 'package:chat_user/features/chat/domain/entities/last_message.dart';
import 'package:chat_user/features/chat/domain/repositories/chat_repository.dart';

class ChatRepositoryImpl implements ChatRepository {
  final ChatRemoteDataSource remoteDataSource;
  final ChatLocalDataSource localDataSource;
  final NetworkInfo networkInfo;

  ChatRepositoryImpl({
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

  ChatMember _memberToEntity(ChatMemberModel m) => ChatMember(
        userId: m.userId,
        username: m.username,
        avatar: m.avatar,
        role: m.role,
        joinedAt: m.joinedAt,
      );

  LastMessage _lastMessageToEntity(LastMessageModel m) => LastMessage(
        id: m.id,
        content: m.content,
        type: m.type,
        senderId: m.senderId,
        createdAt: m.createdAt,
      );

  ChatEntity _mapModelToEntity(ChatModel model) {
    return ChatEntity(
      id: model.id,
      name: model.name,
      isGroup: model.isGroup,
      createdBy: model.createdBy,
      otherUserId: model.otherUserId,
      createdAt: model.createdAt,
      updatedAt: model.updatedAt,
      unreadCount: model.unreadCount,
      members: model.members.map(_memberToEntity).toList(),
      lastMessage: model.lastMessage != null
          ? _lastMessageToEntity(model.lastMessage!)
          : null,
    );
  }

  @override
  Future<ChatEntity> createChat(CreateChatRequest request) async {
    await _checkNetwork();
    return _run(() async {
      final model = await remoteDataSource.createChat(request);
      return _mapModelToEntity(model);
    });
  }

  @override
  Future<ChatEntity> createGroupChat(CreateGroupChatRequest request) async {
    await _checkNetwork();
    return _run(() async {
      final model = await remoteDataSource.createGroupChat(request);
      return _mapModelToEntity(model);
    });
  }

  @override
  Future<List<ChatEntity>> getUserChats() async {
    if (!await networkInfo.isConnected) {
      final cached = localDataSource.getCachedChats();
      if (cached.isEmpty) {
        throw const ApiException(
          type: ApiErrorType.network,
          message: 'No internet connection',
        );
      }
      return cached.map((j) => _mapModelToEntity(ChatModel.fromJson(j))).toList();
    }
    return _run(() async {
      final models = await remoteDataSource.getUserChats();
      await localDataSource.cacheChats(models.map((m) => m.toJson()).toList());
      return models.map(_mapModelToEntity).toList();
    });
  }

  @override
  Future<ChatEntity> getChatById(String chatId) async {
    await _checkNetwork();
    return _run(() async {
      final model = await remoteDataSource.getChatById(chatId);
      return _mapModelToEntity(model);
    });
  }

  @override
  Future<ChatEntity> updateChatInfo(UpdateChatRequest request) async {
    await _checkNetwork();
    return _run(() async {
      final model = await remoteDataSource.updateChatInfo(request);
      return _mapModelToEntity(model);
    });
  }

  @override
  Future<void> deleteChat(String chatId) async {
    await _checkNetwork();
    return _run(() => remoteDataSource.deleteChat(chatId));
  }

  @override
  Future<ChatEntity> addMemberToChat(AddMemberRequest request) async {
    await _checkNetwork();
    return _run(() async {
      final model = await remoteDataSource.addMemberToChat(request);
      return _mapModelToEntity(model);
    });
  }

  @override
  Future<void> removeMemberFromChat(RemoveMemberRequest request) async {
    await _checkNetwork();
    return _run(
      () => remoteDataSource.removeMemberFromChat(request),
    );
  }

  @override
  Future<void> leaveChat(String chatId) async {
    await _checkNetwork();
    return _run(() => remoteDataSource.leaveChat(chatId));
  }
}
