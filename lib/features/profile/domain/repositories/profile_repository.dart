import 'package:chat_user/features/auth/domain/entities/user_entity.dart';
import 'package:chat_user/features/profile/data/models/update_profile_request.dart';

abstract class ProfileRepository {
  Future<UserEntity> getProfile();
  Future<UserEntity> updateProfile(UpdateProfileRequest request);
  Future<String> uploadAvatar(String filePath);
}
