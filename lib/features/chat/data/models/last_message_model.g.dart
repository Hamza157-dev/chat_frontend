// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'last_message_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

LastMessageModel _$LastMessageModelFromJson(Map<String, dynamic> json) =>
    LastMessageModel(
      id: json['id'] as String,
      content: json['content'] as String,
      type: json['type'] as String,
      senderId: json['senderId'] as String,
      createdAt: json['createdAt'] as String?,
    );

Map<String, dynamic> _$LastMessageModelToJson(LastMessageModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'content': instance.content,
      'type': instance.type,
      'senderId': instance.senderId,
      'createdAt': instance.createdAt,
    };
