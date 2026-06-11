// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'chat_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ChatModel _$ChatModelFromJson(Map<String, dynamic> json) => ChatModel(
  id: json['id'] as String,
  name: json['name'] as String?,
  isGroup: json['isGroup'] as bool,
  createdBy: json['createdBy'] as String,
  otherUserId: json['otherUserId'] as String?,
  createdAt: json['createdAt'] as String?,
  updatedAt: json['updatedAt'] as String?,
  unreadCount: (json['unreadCount'] as num?)?.toInt() ?? 0,
  members:
      (json['members'] as List<dynamic>?)
          ?.map((e) => ChatMemberModel.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const [],
  lastMessage: json['lastMessage'] == null
      ? null
      : LastMessageModel.fromJson(json['lastMessage'] as Map<String, dynamic>),
);

Map<String, dynamic> _$ChatModelToJson(ChatModel instance) => <String, dynamic>{
  'id': instance.id,
  'name': instance.name,
  'isGroup': instance.isGroup,
  'createdBy': instance.createdBy,
  'otherUserId': instance.otherUserId,
  'createdAt': instance.createdAt,
  'updatedAt': instance.updatedAt,
  'unreadCount': instance.unreadCount,
  'members': instance.members.map((e) => e.toJson()).toList(),
  'lastMessage': instance.lastMessage?.toJson(),
};
