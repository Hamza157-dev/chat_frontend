import 'package:equatable/equatable.dart';

class MessageEntity extends Equatable {
  final String id;
  final String chatId;
  final String senderId;
  final String content;
  final String type; // 'text' | 'image' | 'file'
  final String? replyToId;
  final MessageEntity? replyTo;
  final String? createdAt;
  final String? editedAt;
  final String? deletedAt;

  const MessageEntity({
    required this.id,
    required this.chatId,
    required this.senderId,
    required this.content,
    required this.type,
    this.replyToId,
    this.replyTo,
    this.createdAt,
    this.editedAt,
    this.deletedAt,
  });

  bool get isDeleted => deletedAt != null;

  MessageEntity copyWith({
    String? id,
    String? chatId,
    String? senderId,
    String? content,
    String? type,
    String? replyToId,
    MessageEntity? replyTo,
    String? createdAt,
    String? editedAt,
    String? deletedAt,
  }) {
    return MessageEntity(
      id: id ?? this.id,
      chatId: chatId ?? this.chatId,
      senderId: senderId ?? this.senderId,
      content: content ?? this.content,
      type: type ?? this.type,
      replyToId: replyToId ?? this.replyToId,
      replyTo: replyTo ?? this.replyTo,
      createdAt: createdAt ?? this.createdAt,
      editedAt: editedAt ?? this.editedAt,
      deletedAt: deletedAt ?? this.deletedAt,
    );
  }

  @override
  List<Object?> get props =>
      [id, chatId, senderId, content, type, replyToId, createdAt, editedAt, deletedAt];
}
