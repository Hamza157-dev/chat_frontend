import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:chat_user/features/auth/domain/entities/user_entity.dart';

part 'auth_state.freezed.dart';

@freezed
class AuthState with _$AuthState {
  const factory AuthState.initial() = AuthInitial;

  const factory AuthState.loading() = AuthLoading;

  const factory AuthState.authenticated({required UserEntity user}) =
      AuthAuthenticated;

  const factory AuthState.unauthenticated() = AuthUnauthenticated;

  const factory AuthState.error({required String message}) = AuthError;

  const factory AuthState.success({String? message}) = AuthSuccess;
}
