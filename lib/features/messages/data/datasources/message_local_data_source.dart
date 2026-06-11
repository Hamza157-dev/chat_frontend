import 'dart:convert';

import 'package:hive/hive.dart';

abstract class MessageLocalDataSource {
  List<Map<String, dynamic>> getCachedMessages(String chatId);
  Future<void> cacheMessages(String chatId, List<Map<String, dynamic>> messages);
}

class MessageLocalDataSourceImpl implements MessageLocalDataSource {
  final Box<String> _box;

  MessageLocalDataSourceImpl(this._box);

  @override
  List<Map<String, dynamic>> getCachedMessages(String chatId) {
    final raw = _box.get(chatId);
    if (raw == null) return [];
    return (jsonDecode(raw) as List).cast<Map<String, dynamic>>();
  }

  @override
  Future<void> cacheMessages(
    String chatId,
    List<Map<String, dynamic>> messages,
  ) =>
      _box.put(chatId, jsonEncode(messages));
}
