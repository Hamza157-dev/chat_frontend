import 'package:chat_user/features/auth/data/models/login_request.dart';
import 'package:chat_user/features/auth/data/models/register_request.dart';
import 'package:chat_user/features/auth/data/models/reset_password_request.dart';
import 'package:chat_user/features/auth/data/models/verify_email_request.dart';
import 'package:chat_user/features/auth/data/models/resend_otp_request.dart';
import 'package:chat_user/features/auth/data/models/forgot_password_request.dart';
import 'package:chat_user/features/auth/domain/entities/user_entity.dart';

abstract class AuthRepository {
  Future<UserEntity> login(LoginRequest request);
  Future<UserEntity> register(RegisterRequest request);
  Future<UserEntity> verifyEmail(VerifyEmailRequest request);
  Future<String> resendOtp(ResendOtpRequest request);
  Future<String> forgotPassword(ForgotPasswordRequest request);
  Future<String> resetPassword(ResetPasswordRequest request);
  Future<String> logout();
  Future<String> refreshToken();
  Future<String> registerFcmToken(String fcmToken);
}
