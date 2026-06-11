import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:chat_user/features/auth/domain/entities/user_entity.dart';

part 'profile_state.freezed.dart';

@freezed
class ProfileState with _$ProfileState {
  const factory ProfileState.initial() = ProfileInitial;

  const factory ProfileState.loading() = ProfileLoading;

  const factory ProfileState.loaded({required UserEntity user}) = ProfileLoaded;

  const factory ProfileState.updated({required UserEntity user}) =
      ProfileUpdated;

  const factory ProfileState.error({required String message}) = ProfileError;
}
