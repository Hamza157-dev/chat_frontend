// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'add_member_request.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

AddMemberRequest _$AddMemberRequestFromJson(Map<String, dynamic> json) =>
    AddMemberRequest(
      userId: json['userId'] as String,
      chatId: json['chatId'] as String,
    );

Map<String, dynamic> _$AddMemberRequestToJson(AddMemberRequest instance) =>
    <String, dynamic>{'userId': instance.userId, 'chatId': instance.chatId};
