import 'package:json_annotation/json_annotation.dart';

part 'chat_member_model.g.dart';

@JsonSerializable()
class ChatMemberModel {
  final String userId;
  final String username;
  final String? avatar;
  final String role;
  final String? joinedAt;

  const ChatMemberModel({
    required this.userId,
    required this.username,
    this.avatar,
    required this.role,
    this.joinedAt,
  });

  factory ChatMemberModel.fromJson(Map<String, dynamic> json) =>
      _$ChatMemberModelFromJson(json);

  Map<String, dynamic> toJson() => _$ChatMemberModelToJson(this);
}
