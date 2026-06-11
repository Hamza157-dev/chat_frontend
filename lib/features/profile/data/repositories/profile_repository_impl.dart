import 'package:chat_user/core/networking/error/api_error_type.dart';
import 'package:chat_user/core/networking/error/api_exception.dart';
import 'package:chat_user/core/networking/network_info/network_info.dart';
import 'package:chat_user/features/auth/data/models/user_model.dart';
import 'package:chat_user/features/auth/domain/entities/user_entity.dart';
import 'package:chat_user/features/profile/data/datasources/profile_local_data_source.dart';
import 'package:chat_user/features/profile/data/datasources/profile_remote_data_source.dart';
import 'package:chat_user/features/profile/data/models/update_profile_request.dart';
import 'package:chat_user/features/profile/domain/repositories/profile_repository.dart';

class ProfileRepositoryImpl implements ProfileRepository {
  final ProfileRemoteDataSource remoteDataSource;
  final ProfileLocalDataSource localDataSource;
  final NetworkInfo networkInfo;

  ProfileRepositoryImpl({
    required this.remoteDataSource,
    required this.localDataSource,
    required this.networkInfo,
  });

  /// Checks network connectivity and throws if not connected
  Future<void> _checkNetwork() async {
    if (!await networkInfo.isConnected) {
      throw const ApiException(
        type: ApiErrorType.network,
        message: 'No internet connection',
      );
    }
  }

  /// Wraps async operations with error handling
  Future<T> _run<T>(Future<T> Function() operation) async {
    try {
      return await operation();
    } on ApiException {
      rethrow;
    } catch (e) {
      throw ApiException(type: ApiErrorType.unknown, message: e.toString());
    }
  }

  /// Maps UserModel to UserEntity
  UserEntity _mapModelToEntity(UserModel model) {
    return UserEntity(
      id: model.id,
      email: model.email,
      username: model.username,
      phone: model.phone,
      role: model.role,
      avatar: model.avatar,
    );
  }

  @override
  Future<UserEntity> getProfile() async {
    if (!await networkInfo.isConnected) {
      final cached = localDataSource.getCachedProfile();
      if (cached != null) {
        return _mapModelToEntity(UserModel.fromJson(cached));
      }
      throw const ApiException(
        type: ApiErrorType.network,
        message: 'No internet connection',
      );
    }
    return _run(() async {
      final model = await remoteDataSource.getProfile();
      await localDataSource.cacheProfile(model.toJson());
      return _mapModelToEntity(model);
    });
  }

  @override
  Future<UserEntity> updateProfile(UpdateProfileRequest request) async {
    await _checkNetwork();
    return _run(() async {
      final model = await remoteDataSource.updateProfile(request);
      return _mapModelToEntity(model);
    });
  }

  @override
  Future<String> uploadAvatar(String filePath) async {
    await _checkNetwork();
    return _run(
        () => remoteDataSource.uploadAvatar(filePath));
  }
}
