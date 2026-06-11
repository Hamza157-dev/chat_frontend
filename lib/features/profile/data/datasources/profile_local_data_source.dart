import 'dart:convert';

import 'package:hive/hive.dart';

abstract class ProfileLocalDataSource {
  Map<String, dynamic>? getCachedProfile();
  Future<void> cacheProfile(Map<String, dynamic> profile);
}

class ProfileLocalDataSourceImpl implements ProfileLocalDataSource {
  final Box<String> _box;

  ProfileLocalDataSourceImpl(this._box);

  @override
  Map<String, dynamic>? getCachedProfile() {
    final raw = _box.get('profile');
    if (raw == null) return null;
    return jsonDecode(raw) as Map<String, dynamic>;
  }

  @override
  Future<void> cacheProfile(Map<String, dynamic> profile) =>
      _box.put('profile', jsonEncode(profile));
}
