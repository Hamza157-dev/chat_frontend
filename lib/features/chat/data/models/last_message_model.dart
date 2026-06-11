import 'package:json_annotation/json_annotation.dart';

part 'last_message_model.g.dart';

@JsonSerializable()
class LastMessageModel {
  final String id;
  final String content;
  final String type;
  final String senderId;
  final String? createdAt;

  const LastMessageModel({
    required this.id,
    required this.content,
    required this.type,
    required this.senderId,
    this.createdAt,
  });

  factory LastMessageModel.fromJson(Map<String, dynamic> json) =>
      _$LastMessageModelFromJson(json);

  Map<String, dynamic> toJson() => _$LastMessageModelToJson(this);
}
