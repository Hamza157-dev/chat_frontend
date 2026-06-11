import 'package:json_annotation/json_annotation.dart';

part 'remove_member_request.g.dart';

@JsonSerializable()
class RemoveMemberRequest {
  final String userId;
  final String chatId;

  const RemoveMemberRequest({required this.userId, required this.chatId});

  factory RemoveMemberRequest.fromJson(Map<String, dynamic> json) =>
      _$RemoveMemberRequestFromJson(json);

  Map<String, dynamic> toJson() => _$RemoveMemberRequestToJson(this);
}