// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'message_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

MessageModel _$MessageModelFromJson(Map<String, dynamic> json) => MessageModel(
  id: json['id'] as String,
  chatId: json['chatId'] as String,
  senderId: json['senderId'] as String,
  content: json['content'] as String,
  type: json['type'] as String,
  replyToId: json['replyToId'] as String?,
  replyTo: json['replyTo'] == null
      ? null
      : MessageModel.fromJson(json['replyTo'] as Map<String, dynamic>),
  createdAt: json['createdAt'] as String?,
  editedAt: json['editedAt'] as String?,
  deletedAt: json['deletedAt'] as String?,
  replyToContent: json['replyToContent'] as String?,
  replyToSenderId: json['replyToSenderId'] as String?,
  replyToType: json['replyToType'] as String?,
);

Map<String, dynamic> _$MessageModelToJson(MessageModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'chatId': instance.chatId,
      'senderId': instance.senderId,
      'content': instance.content,
      'type': instance.type,
      'replyToId': instance.replyToId,
      'replyTo': instance.replyTo?.toJson(),
      'createdAt': instance.createdAt,
      'editedAt': instance.editedAt,
      'deletedAt': instance.deletedAt,
    };
