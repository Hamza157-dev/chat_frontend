// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'send_message_request.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

SendMessageRequest _$SendMessageRequestFromJson(Map<String, dynamic> json) =>
    SendMessageRequest(
      chatId: json['chatId'] as String,
      content: json['content'] as String,
      type: json['type'] as String? ?? 'text',
      replyToId: json['replyToId'] as String?,
    );

Map<String, dynamic> _$SendMessageRequestToJson(SendMessageRequest instance) =>
    <String, dynamic>{
      'chatId': instance.chatId,
      'content': instance.content,
      'type': instance.type,
      'replyToId': instance.replyToId,
    };
