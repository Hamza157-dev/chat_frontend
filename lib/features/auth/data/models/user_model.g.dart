// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'user_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

UserModel _$UserModelFromJson(Map<String, dynamic> json) => UserModel(
  id: json['id'] as String,
  email: json['email'] as String,
  username: json['username'] as String,
  phone: json['phone'] as String,
  fcmToken: json['fcmToken'] as String?,
  role: const UserRoleConverter().fromJson(json['role'] as String),
  isBanned: json['isBanned'] as bool?,
  verified: json['verified'] as bool?,
  avatar: json['avatar'] as String?,
);

Map<String, dynamic> _$UserModelToJson(UserModel instance) => <String, dynamic>{
  'id': instance.id,
  'email': instance.email,
  'username': instance.username,
  'phone': instance.phone,
  'fcmToken': instance.fcmToken,
  'role': const UserRoleConverter().toJson(instance.role),
  'isBanned': instance.isBanned,
  'verified': instance.verified,
  'avatar': instance.avatar,
};
