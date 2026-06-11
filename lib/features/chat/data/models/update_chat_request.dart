import 'package:json_annotation/json_annotation.dart';

part 'update_chat_request.g.dart';

@JsonSerializable()
class UpdateChatRequest {
  final String chatId;  
  final String name;

  const UpdateChatRequest({required this.name, required this.chatId});

  factory UpdateChatRequest.fromJson(Map<String, dynamic> json) =>
      _$UpdateChatRequestFromJson(json);

  Map<String, dynamic> toJson() => _$UpdateChatRequestToJson(this);
}
