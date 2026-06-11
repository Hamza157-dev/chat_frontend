import 'package:equatable/equatable.dart';
import 'package:chat_user/core/services/user_role.dart';

class UserEntity extends Equatable {
  final String id;
  final String email;
  final String username;
  final String phone;
  final UserRole role;
  final String? avatar;

  const UserEntity({
    required this.id,
    required this.email,
    required this.username,
    required this.phone,
    required this.role,
    this.avatar,
  });

  UserEntity copyWith({String? avatar}) {
    return UserEntity(
      id: id,
      email: email,
      username: username,
      phone: phone,
      role: role,
      avatar: avatar ?? this.avatar,
    );
  }

  @override
  List<Object?> get props => [id, email, username, phone, role, avatar];
}
