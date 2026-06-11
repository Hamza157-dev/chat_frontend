import 'package:json_annotation/json_annotation.dart';

part 'add_member_request.g.dart';

@JsonSerializable()
class AddMemberRequest {
  final String userId;
  final String chatId;

  const AddMemberRequest({required this.userId, required this.chatId});

  factory AddMemberRequest.fromJson(Map<String, dynamic> json) =>
      _$AddMemberRequestFromJson(json);

  Map<String, dynamic> toJson() => _$AddMemberRequestToJson(this);
}