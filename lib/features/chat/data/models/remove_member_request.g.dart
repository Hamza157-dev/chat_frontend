// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'remove_member_request.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

RemoveMemberRequest _$RemoveMemberRequestFromJson(Map<String, dynamic> json) =>
    RemoveMemberRequest(
      userId: json['userId'] as String,
      chatId: json['chatId'] as String,
    );

Map<String, dynamic> _$RemoveMemberRequestToJson(
  RemoveMemberRequest instance,
) => <String, dynamic>{'userId': instance.userId, 'chatId': instance.chatId};
