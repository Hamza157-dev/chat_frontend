import 'dart:convert';

import 'package:hive/hive.dart';

abstract class ChatLocalDataSource {
  List<Map<String, dynamic>> getCachedChats();
  Future<void> cacheChats(List<Map<String, dynamic>> chats);
}

class ChatLocalDataSourceImpl implements ChatLocalDataSource {
  final Box<String> _box;

  ChatLocalDataSourceImpl(this._box);

  @override
  List<Map<String, dynamic>> getCachedChats() {
    final raw = _box.get('user_chats');
    if (raw == null) return [];
    return (jsonDecode(raw) as List).cast<Map<String, dynamic>>();
  }

  @override
  Future<void> cacheChats(List<Map<String, dynamic>> chats) =>
      _box.put('user_chats', jsonEncode(chats));
}
