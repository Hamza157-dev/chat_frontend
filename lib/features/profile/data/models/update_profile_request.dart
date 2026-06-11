import 'package:json_annotation/json_annotation.dart';

part 'update_profile_request.g.dart';

/// Aligned with backend updateUserService allowed fields: username, email, phone.
@JsonSerializable(includeIfNull: false)
class UpdateProfileRequest {
  final String? username;
  final String? email;
  final String? phone;

  const UpdateProfileRequest({
    this.username,
    this.email,
    this.phone,
  });

  factory UpdateProfileRequest.fromJson(Map<String, dynamic> json) =>
      _$UpdateProfileRequestFromJson(json);

  Map<String, dynamic> toJson() => _$UpdateProfileRequestToJson(this);
}
