import 'package:equatable/equatable.dart';

class LastMessage extends Equatable {
  final String id;
  final String content;
  final String type;
  final String senderId;
  final String? createdAt;

  const LastMessage({
    required this.id,
    required this.content,
    required this.type,
    required this.senderId,
    this.createdAt,
  });

  @override
  List<Object?> get props => [id, content, type, senderId, createdAt];
}
