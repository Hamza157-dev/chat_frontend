import 'package:freezed_annotation/freezed_annotation.dart';

part 'auth_event.freezed.dart';

@freezed
class AuthEvent with _$AuthEvent {
  const factory AuthEvent.login({
    required String email,
    required String password,
  }) = LoginEvent;

  const factory AuthEvent.register({
    required String email,
    required String password,
    required String username,
    required String phone,
  }) = RegisterEvent;

  const factory AuthEvent.verifyEmail({
    required String email,
    required String code,
  }) = VerifyEmailEvent;

  const factory AuthEvent.resendOtp({
    required String email,
  }) = ResendOtpEvent;

  const factory AuthEvent.forgotPassword({
    required String email,
  }) = ForgotPasswordEvent;

  const factory AuthEvent.resetPassword({
    required String email,
    required String code,
    required String password,
  }) = ResetPasswordEvent;

  const factory AuthEvent.logout() = LogoutEvent;

}
