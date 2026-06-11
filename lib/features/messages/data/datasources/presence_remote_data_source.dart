import 'package:chat_user/core/constants/api_constants.dart';
import 'package:chat_user/core/networking/dio_client.dart';
import 'package:chat_user/core/networking/error/error_mapper.dart';
import 'package:dio/dio.dart';

abstract class PresenceRemoteDataSource {
  Future<bool> getPresenceStatus(String userId);
  Future<DateTime?> getLastSeen(String userId);
}

class PresenceRemoteDataSourceImpl implements PresenceRemoteDataSource {
  final DioClient dioClient;

  PresenceRemoteDataSourceImpl(this.dioClient);

  @override
  Future<bool> getPresenceStatus(String userId) async {
    try {
      final response = await dioClient.get(ApiEndPoints.checkPresence(userId));
      final data = response.data as Map<String, dynamic>? ?? {};
      return data['isOnline'] as bool? ?? false;
    } on DioException catch (e) {
      throw ErrorMapper.fromDio(e);
    }
  }

  @override
  Future<DateTime?> getLastSeen(String userId) async {
    try {
      final response = await dioClient.get(ApiEndPoints.lastSeen(userId));
      final data = response.data as Map<String, dynamic>? ?? {};
      final raw = data['lastSeen']?.toString();
      return raw != null ? DateTime.tryParse(raw)?.toLocal() : null;
    } on DioException catch (e) {
      throw ErrorMapper.fromDio(e);
    }
  }
}
