import 'package:dio/dio.dart';
import 'package:chat_user/core/constants/api_constants.dart';
import 'package:chat_user/core/networking/dio_client.dart';
import 'package:chat_user/core/networking/error/error_mapper.dart';
import 'package:chat_user/features/auth/data/models/auth_response.dart';
import 'package:chat_user/features/auth/data/models/forgot_password_request.dart';
import 'package:chat_user/features/auth/data/models/login_request.dart';
import 'package:chat_user/features/auth/data/models/register_request.dart';
import 'package:chat_user/features/auth/data/models/resend_otp_request.dart';
import 'package:chat_user/features/auth/data/models/reset_password_request.dart';
import 'package:chat_user/features/auth/data/models/user_model.dart';
import 'package:chat_user/features/auth/data/models/verify_email_request.dart';

abstract class AuthRemoteDataSource {
  Future<AuthResponse> login(LoginRequest loginRequest);
  Future<AuthResponse> register(RegisterRequest registerRequest);
  Future<AuthResponse> verifyEmail(VerifyEmailRequest verifyEmailRequest);
  Future<String> resendOtp(ResendOtpRequest resendOtpRequest);
  Future<String> forgotPassword(ForgotPasswordRequest forgotPasswordRequest);
  Future<String> resetPassword(ResetPasswordRequest resetPasswordRequest);
  Future<String> logout(String? refreshToken);
  Future<AuthResponse> refreshToken(String refreshToken);
  Future<String> registerFcmToken(String fcmToken);
}

class AuthRemoteDataSourceImpl implements AuthRemoteDataSource {
  final DioClient dioClient;

  AuthRemoteDataSourceImpl(this.dioClient);

  /// authResponse / authResponseNoTokens do not include fcmToken; ensure safe parse.
  static Map<String, dynamic> _userMapFromAuthResponse(
    Map<String, dynamic> map,
  ) {
    final out = Map<String, dynamic>.from(map);
    out['fcmToken'] ??= '';
    return out;
  }

  @override
  Future<AuthResponse> login(LoginRequest request) async {
    try {
      final response = await dioClient.post(
        ApiEndPoints.login,
        data: request.toJson(),
      );

      final data = response.data as Map<String, dynamic>;
      final accessToken = data['accessToken'] as String? ?? '';
      final refreshToken = data['refreshToken'] as String? ?? '';
      final user = UserModel.fromJson(_userMapFromAuthResponse(data));

      return AuthResponse(
        accessToken: accessToken,
        refreshToken: refreshToken,
        user: user,
      );
    } on DioException catch (e) {
      throw ErrorMapper.fromDio(e);
    }
  }

  @override
  Future<AuthResponse> register(RegisterRequest request) async {
    try {
      final response = await dioClient.post(
        ApiEndPoints.register,
        data: request.toJson(),
      );

      final data = response.data as Map<String, dynamic>;
      // Backend: { user: authResponseNoTokens(newUser), message, requiresVerification: true }
      final userMap = data['user'] as Map<String, dynamic>? ?? data;
      final user = UserModel.fromJson(_userMapFromAuthResponse(userMap));
      return AuthResponse(
        user: user,
      );
    } on DioException catch (e) {
      throw ErrorMapper.fromDio(e);
    }
  }

  @override
  Future<AuthResponse> verifyEmail(
    VerifyEmailRequest verifyEmailRequest,
  ) async {
    try {
      final response = await dioClient.post(
        ApiEndPoints.verifyEmail,
        data: verifyEmailRequest.toJson(),
      );

      final data = response.data as Map<String, dynamic>;

      final accessToken = data['accessToken'] as String? ?? '';
      final refreshToken = data['refreshToken'] as String? ?? '';
      final user = UserModel.fromJson(_userMapFromAuthResponse(data));
      return AuthResponse(
        accessToken: accessToken,
        refreshToken: refreshToken,
        user: user,
      );
    } on DioException catch (e) {
      throw ErrorMapper.fromDio(e);
    }
  }

  @override
  Future<String> resendOtp(ResendOtpRequest resendOtpRequest) async {
    try {
      await dioClient.post(
        ApiEndPoints.resendOtp,
        data: resendOtpRequest.toJson(),
      );

      return 'OTP sent successfully';
    } on DioException catch (e) {
      throw ErrorMapper.fromDio(e);
    }
  }

  @override
  Future<String> forgotPassword(
    ForgotPasswordRequest forgotPasswordRequest,
  ) async {
    try {
      final response = await dioClient.post(
        ApiEndPoints.forgotPassword,
        data: forgotPasswordRequest.toJson(),
      );
      final message = response.data['message'] as String? ?? '';
      return message;
    } on DioException catch (e) {
      throw ErrorMapper.fromDio(e);
    }
  }

  @override
  Future<String> resetPassword(
    ResetPasswordRequest resetPasswordRequest,
  ) async {
    try {
      await dioClient.post(
        ApiEndPoints.resetPassword,
        data: resetPasswordRequest.toJson(),
      );
      return 'Password reset successfully';
    } on DioException catch (e) {
      throw ErrorMapper.fromDio(e);
    }
  }

  @override
  Future<String> logout(String? refreshToken) async {
    try {
      await dioClient.post(
        ApiEndPoints.logout,
        data: refreshToken != null ? {'refreshToken': refreshToken} : null,
      );

      return 'Logged out successfully';
    } on DioException catch (e) {
      throw ErrorMapper.fromDio(e);
    }
  }

  @override
  Future<AuthResponse> refreshToken(String refreshToken) async {
    try {
      final response = await dioClient.post(
        ApiEndPoints.refreshToken,
        data: {'refreshToken': refreshToken},
      );
      final accessToken = response.data['accessToken'] as String? ?? '';
      // Use the rotated refresh token from the server if provided;
      // otherwise keep the existing one so we never persist an empty value.
      final newRefreshToken =
          response.data['refreshToken'] as String? ?? refreshToken;
      return AuthResponse(
        accessToken: accessToken,
        refreshToken: newRefreshToken,
      );
    } on DioException catch (e) {
      throw ErrorMapper.fromDio(e);
    }
  }

  @override
  Future<String> registerFcmToken(String fcmToken) async {
    try {
      final response = await dioClient.post(
        ApiEndPoints.registerFcmToken,
        data: {'fcmToken': fcmToken},
      );
      final message = response.data['message'] as String? ?? '';
      return message;
    } on DioException catch (e) {
      throw ErrorMapper.fromDio(e);
    }
  }
}
