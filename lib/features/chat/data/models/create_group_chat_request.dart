import 'package:json_annotation/json_annotation.dart';

part 'create_group_chat_request.g.dart';

@JsonSerializable()
class CreateGroupChatRequest {
  final String name;
  final List<String>? memberIds;

  const CreateGroupChatRequest({
    required this.name,
    this.memberIds,
  });

  factory CreateGroupChatRequest.fromJson(Map<String, dynamic> json) =>
      _$CreateGroupChatRequestFromJson(json);

  Map<String, dynamic> toJson() => _$CreateGroupChatRequestToJson(this);
}
