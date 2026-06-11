import 'package:equatable/equatable.dart';

class ChatMember extends Equatable {
  final String userId;
  final String username;
  final String? avatar;
  final String role;
  final String? joinedAt;

  const ChatMember({
    required this.userId,
    required this.username,
    this.avatar,
    required this.role,
    this.joinedAt,
  });

  @override
  List<Object?> get props => [userId, username, avatar, role, joinedAt];
}
