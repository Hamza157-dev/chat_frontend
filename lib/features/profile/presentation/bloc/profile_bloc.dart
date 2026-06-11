import 'package:chat_user/core/networking/error/api_exception.dart';
import 'package:chat_user/core/services/error_display_service.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:chat_user/features/profile/domain/repositories/profile_repository.dart';
import 'package:chat_user/features/profile/presentation/bloc/profile_event.dart';
import 'package:chat_user/features/profile/presentation/bloc/profile_state.dart';

class ProfileBloc extends Bloc<ProfileEvent, ProfileState> {
  final ProfileRepository profileRepository;
  final ErrorDisplayService errorDisplayService;

  ProfileBloc({
    required this.profileRepository,
    required this.errorDisplayService,
  }) : super(const ProfileState.initial()) {
    on<GetProfileEvent>(_onGetProfile);
    on<UpdateProfileEvent>(_onUpdateProfile);
    on<UploadAvatarEvent>(_onUploadAvatar);
  }

  Future<void> _onGetProfile(
    GetProfileEvent event,
    Emitter<ProfileState> emit,
  ) async {
    emit(const ProfileState.loading());

    try {
      final user = await profileRepository.getProfile();
      emit(ProfileState.loaded(user: user));
    } catch (e) {
      errorDisplayService.showError(e);
      emit(
        ProfileState.error(
          message: e is ApiException ? e.message : e.toString(),
        ),
      );
    }
  }

  Future<void> _onUpdateProfile(
    UpdateProfileEvent event,
    Emitter<ProfileState> emit,
  ) async {
    emit(const ProfileState.loading());

    try {
      final user = await profileRepository.updateProfile(event.request);
      emit(ProfileState.updated(user: user));
    } catch (e) {
      errorDisplayService.showError(e);
      emit(
        ProfileState.error(
          message: e is ApiException ? e.message : e.toString(),
        ),
      );
    }
  }

  Future<void> _onUploadAvatar(
    UploadAvatarEvent event,
    Emitter<ProfileState> emit,
  ) async {
    final current = state;
    try {
      final avatarUrl = await profileRepository.uploadAvatar(event.filePath);

      if (avatarUrl.isNotEmpty) {
        // If backend returns avatar URL directly, update immediately.
        if (current is ProfileLoaded) {
          emit(ProfileState.loaded(user: current.user.copyWith(avatar: avatarUrl)));
        } else if (current is ProfileUpdated) {
          emit(ProfileState.updated(user: current.user.copyWith(avatar: avatarUrl)));
        }
        return;
      }

      // Fallback for endpoints that only return a success message.
      final refreshedUser = await profileRepository.getProfile();
      if (current is ProfileUpdated) {
        emit(ProfileState.updated(user: refreshedUser));
      } else {
        emit(ProfileState.loaded(user: refreshedUser));
      }
    } catch (e) {
      errorDisplayService.showError(e);
    }
  }
}
