import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:chat_user/core/storage/error/storage_exception.dart';
import 'package:chat_user/core/storage/secure/secure_storage.dart';

class SecureStorageImpl implements SecureStorage {
  final FlutterSecureStorage storage;

  SecureStorageImpl(this.storage);

  @override
  Future<void> saveAccessToken(String token) async {
    try {
      await storage.write(key: 'access_token', value: token);
    } catch (e) {
      throw StorageWriteException(
        'Failed to save access token: ${e.toString()}',
      );
    }
  }

  @override
  Future<String?> getAccessToken() async {
    try {
      return await storage.read(key: 'access_token');
    } catch (e) {
      throw StorageReadException(
        'Failed to read access token: ${e.toString()}',
      );
    }
  }

  @override
  Future<void> saveRefreshToken(String token) async {
    try {
      await storage.write(key: 'refresh_token', value: token);
    } catch (e) {
      throw StorageWriteException(
        'Failed to save refresh token: ${e.toString()}',
      );
    }
  }

  @override
  Future<String?> getRefreshToken() async {
    try {
      return await storage.read(key: 'refresh_token');
    } catch (e) {
      throw StorageReadException(
        'Failed to read refresh token: ${e.toString()}',
      );
    }
  }

  @override
  Future<void> clear() async {
    try {
      await storage.deleteAll();
    } catch (e) {
      throw StorageDeleteException('Failed to clear storage: ${e.toString()}');
    }
  }
}
