import 'package:json_annotation/json_annotation.dart';

part 'message_model.g.dart';

@JsonSerializable(explicitToJson: true)
class MessageModel {
  final String id;
  final String chatId;
  final String senderId;
  final String content;
  final String type;
  final String? replyToId;
  final MessageModel? replyTo;
  final String? createdAt;
  final String? editedAt;
  final String? deletedAt;

  // Flat reply fields returned by the backend (no nested replyTo object).
  @JsonKey(includeToJson: false)
  final String? replyToContent;
  @JsonKey(includeToJson: false)
  final String? replyToSenderId;
  @JsonKey(includeToJson: false)
  final String? replyToType;

  const MessageModel({
    required this.id,
    required this.chatId,
    required this.senderId,
    required this.content,
    required this.type,
    this.replyToId,
    this.replyTo,
    this.createdAt,
    this.editedAt,
    this.deletedAt,
    this.replyToContent,
    this.replyToSenderId,
    this.replyToType,
  });

  factory MessageModel.fromJson(Map<String, dynamic> json) =>
      _$MessageModelFromJson(json);

  Map<String, dynamic> toJson() => _$MessageModelToJson(this);
}
