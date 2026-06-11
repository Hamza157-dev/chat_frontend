import 'package:chat_user/features/chat/data/models/chat_member_model.dart';
import 'package:chat_user/features/chat/data/models/last_message_model.dart';
import 'package:json_annotation/json_annotation.dart';

part 'chat_model.g.dart';

@JsonSerializable(explicitToJson: true)
class ChatModel {
  final String id;
  final String? name;
  final bool isGroup;
  final String createdBy;
  final String? otherUserId;
  final String? createdAt;
  final String? updatedAt;
  final int unreadCount;
  final List<ChatMemberModel> members;
  final LastMessageModel? lastMessage;

  const ChatModel({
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

  factory ChatModel.fromJson(Map<String, dynamic> json) =>
      _$ChatModelFromJson(json);

  Map<String, dynamic> toJson() => _$ChatModelToJson(this);
}
