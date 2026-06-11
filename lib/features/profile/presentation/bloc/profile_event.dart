import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:chat_user/features/profile/data/models/update_profile_request.dart';

part 'profile_event.freezed.dart';

@freezed
class ProfileEvent with _$ProfileEvent {
  const factory ProfileEvent.getProfile() = GetProfileEvent;

  const factory ProfileEvent.updateProfile({
    required UpdateProfileRequest request,
  }) = UpdateProfileEvent;

  const factory ProfileEvent.uploadAvatar({
    required String filePath,
  }) = UploadAvatarEvent;
}
