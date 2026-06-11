// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'update_chat_request.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

UpdateChatRequest _$UpdateChatRequestFromJson(Map<String, dynamic> json) =>
    UpdateChatRequest(
      name: json['name'] as String,
      chatId: json['chatId'] as String,
    );

Map<String, dynamic> _$UpdateChatRequestToJson(UpdateChatRequest instance) =>
    <String, dynamic>{'chatId': instance.chatId, 'name': instance.name};
