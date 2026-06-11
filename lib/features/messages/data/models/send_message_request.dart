import 'package:json_annotation/json_annotation.dart';

part 'send_message_request.g.dart';

@JsonSerializable()
class SendMessageRequest {
  final String chatId;
  final String content;
  final String type;
  final String? replyToId;

  const SendMessageRequest({
    required this.chatId,
    required this.content,
    this.type = 'text',
    this.replyToId,
  });

  factory SendMessageRequest.fromJson(Map<String, dynamic> json) =>
      _$SendMessageRequestFromJson(json);

  Map<String, dynamic> toJson() => _$SendMessageRequestToJson(this);
}
