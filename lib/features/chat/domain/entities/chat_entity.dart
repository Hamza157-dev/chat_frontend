import 'package:equatable/equatable.dart';
import 'package:chat_user/features/chat/domain/entities/chat_member.dart';
import 'package:chat_user/features/chat/domain/entities/last_message.dart';

class ChatEntity extends Equatable {
  final String id;
  final String? name;
  final bool isGroup;
  final String createdBy;
  final String? otherUserId;
  final String? createdAt;
  final String? updatedAt;
  final int unreadCount;
  final List<ChatMember> members;
  final LastMessage? lastMessage;

  const ChatEntity({
    required this.id,
    this.name,
    required this.isGroup,
    required this.createdBy,
    this.otherUserId,
    this.createdAt,
    this.updatedAt,
    this.unreadCount = 0,
    this.members = const [],
    this.lastMessage,
  });

  ChatEntity copyWith({int? unreadCount, List<ChatMember>? members, LastMessage? lastMessage}) {
    return ChatEntity(
      id: id,
      name: name,
      isGroup: isGroup,
      createdBy: createdBy,
      otherUserId: otherUserId,
      createdAt: createdAt,
      updatedAt: updatedAt,
      unreadCount: unreadCount ?? this.unreadCount,
      members: members ?? this.members,
      lastMessage: lastMessage ?? this.lastMessage,
    );
  }

  @override
  List<Object?> get props => [id, name, isGroup, createdBy, otherUserId, createdAt, updatedAt, unreadCount, members, lastMessage];
}
