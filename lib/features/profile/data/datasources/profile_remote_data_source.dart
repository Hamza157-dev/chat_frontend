import 'package:dio/dio.dart';
import 'package:chat_user/core/constants/api_constants.dart';
import 'package:chat_user/core/networking/dio_client.dart';
import 'package:chat_user/core/networking/error/error_mapper.dart';
import 'package:chat_user/features/auth/data/models/user_model.dart';
import 'package:chat_user/features/profile/data/models/update_profile_request.dart';

abstract class ProfileRemoteDataSource {
  Future<UserModel> getProfile();
  Future<UserModel> updateProfile(UpdateProfileRequest request);
  Future<String> uploadAvatar(String filePath);
}

class ProfileRemoteDataSourceImpl implements ProfileRemoteDataSource {
  final DioClient dioClient;

  ProfileRemoteDataSourceImpl(this.dioClient);

  @override
  Future<UserModel> getProfile() async {
    try {
      final response = await dioClient.get(ApiEndPoints.userMe);
      return UserModel.fromJson(response.data as Map<String, dynamic>? ?? {});
    } on DioException catch (e) {
      throw ErrorMapper.fromDio(e);
    }
  }

  @override
  Future<UserModel> updateProfile(UpdateProfileRequest request) async {
    try {
      final response = await dioClient.put(
        ApiEndPoints.userMe,
        data: request.toJson(),
      );
      return UserModel.fromJson(response.data as Map<String, dynamic>? ?? {});
    } on DioException catch (e) {
      throw ErrorMapper.fromDio(e);
    }
  }

  @override
  Future<String> uploadAvatar(String filePath) async {
    try {
      final formData = FormData.fromMap({
        'file': await MultipartFile.fromFile(filePath, filename: 'avatar.jpg'),
      });
      final response = await dioClient.post(
        ApiEndPoints.userMeAvatar,
        data: formData,
      );
      final data = response.data as Map<String, dynamic>? ?? {};

      final topLevelAvatar = data['avatar'];
      if (topLevelAvatar is String && topLevelAvatar.isNotEmpty) {
        return topLevelAvatar;
      }

      final nestedUser = data['user'];
      if (nestedUser is Map<String, dynamic>) {
        final nestedAvatar = nestedUser['avatar'];
        if (nestedAvatar is String && nestedAvatar.isNotEmpty) {
          return nestedAvatar;
        }
      }

      // Some backend responses only return a success message.
      return '';
    } on DioException catch (e) {
      throw ErrorMapper.fromDio(e);
    }
  }
}
