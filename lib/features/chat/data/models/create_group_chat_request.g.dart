// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'create_group_chat_request.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

CreateGroupChatRequest _$CreateGroupChatRequestFromJson(
  Map<String, dynamic> json,
) => CreateGroupChatRequest(
  name: json['name'] as String,
  memberIds: (json['memberIds'] as List<dynamic>?)
      ?.map((e) => e as String)
      .toList(),
);

Map<String, dynamic> _$CreateGroupChatRequestToJson(
  CreateGroupChatRequest instance,
) => <String, dynamic>{'name': instance.name, 'memberIds': instance.memberIds};
