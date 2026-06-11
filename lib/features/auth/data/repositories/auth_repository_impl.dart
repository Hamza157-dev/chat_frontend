import 'package:chat_user/core/networking/error/api_error_type.dart';
import 'package:chat_user/core/networking/error/api_exception.dart';
import 'package:chat_user/core/networking/interceptors/token_provider.dart';
import 'package:chat_user/core/networking/network_info/network_info.dart';
import 'package:chat_user/core/services/user_role.dart';
import 'package:chat_user/features/auth/data/datasources/auth_remote_data_source.dart';
import 'package:chat_user/features/auth/data/models/auth_response.dart';
import 'package:chat_user/features/auth/data/models/forgot_password_request.dart';
import 'package:chat_user/features/auth/data/models/login_request.dart';
import 'package:chat_user/features/auth/data/models/register_request.dart';
import 'package:chat_user/features/auth/data/models/resend_otp_request.dart';
import 'package:chat_user/features/auth/data/models/reset_password_request.dart';
import 'package:chat_user/features/auth/data/models/verify_email_request.dart';
import 'package:chat_user/features/auth/domain/entities/user_entity.dart';
import 'package:chat_user/features/auth/domain/repositories/auth_repository.dart';

class AuthRepositoryImpl implements AuthRepository {
  final AuthRemoteDataSource remoteDataSource;
  final NetworkInfo networkInfo;
  final TokenProvider tokenProvider;

  AuthRepositoryImpl({
    required this.remoteDataSource,
    required this.networkInfo,
    required this.tokenProvider,
  });

  /// Checks network connectivity and throws if not connected
  Future<void> _checkNetwork() async {
    if (!await networkInfo.isConnected) {
      throw const ApiException(
        type: ApiErrorType.network,
        message: 'No internet connection',
      );
    }
  }

  /// Wraps async operations with error handling
  Future<T> _run<T>(Future<T> Function() operation) async {
    try {
      return await operation();
    } on ApiException {
      rethrow;
    } catch (e) {
      throw ApiException(type: ApiErrorType.unknown, message: e.toString());
    }
  }

  /// Saves tokens and maps AuthResponse to UserEntity
  Future<UserEntity> _handleAuthResponse(AuthResponse response) async {
    await tokenProvider.saveTokens(
      accessToken: response.accessToken ?? '',
      refreshToken: response.refreshToken ?? '',
    );

    return UserEntity(
      id: response.user?.id ?? '',
      email: response.user?.email ?? '',
      username: response.user?.username ?? '',
      phone: response.user?.phone ?? '',
      role: response.user?.role ?? UserRole.user,
    );
  }

  @override
  Future<UserEntity> login(LoginRequest request) async {
    await _checkNetwork();
    return _run(() async {
      final response = await remoteDataSource.login(request);
      return _handleAuthResponse(response);
    });
  }

  @override
  Future<UserEntity> register(RegisterRequest request) async {
    await _checkNetwork();
    return _run(() async {
      final response = await remoteDataSource.register(request);
      // Backend returns no tokens on registration — user must verify email first.
      // Do NOT call _handleAuthResponse; that would save empty strings to storage.
      return UserEntity(
        id: response.user?.id ?? '',
        email: response.user?.email ?? '',
        username: response.user?.username ?? '',
        phone: response.user?.phone ?? '',
        role: response.user?.role ?? UserRole.user,
      );
    });
  }

  @override
  Future<String> refreshToken() async {
    await _checkNetwork();
    return _run(() async {
      final refreshToken = await tokenProvider.getRefreshToken();
      if (refreshToken == null || refreshToken.isEmpty) {
        throw const ApiException(
          type: ApiErrorType.unauthorized,
          message: 'No refresh token available',
        );
      }

      final response = await remoteDataSource.refreshToken(refreshToken);
      await tokenProvider.saveTokens(
        accessToken: response.accessToken ?? '',
        refreshToken: response.refreshToken ?? '',
      );
      return 'Token refreshed successfully';
    });
  }

  @override
  Future<String> registerFcmToken(String fcmToken) async {
    await _checkNetwork();
    return _run(() async {
      await remoteDataSource.registerFcmToken(fcmToken);
      return 'FCM token registered successfully';
    });
  }

  @override
  Future<UserEntity> verifyEmail(VerifyEmailRequest request) async {
    await _checkNetwork();
    return _run(() async {
      final response = await remoteDataSource.verifyEmail(request);
      return _handleAuthResponse(response);
    });
  }

  @override
  Future<String> resendOtp(ResendOtpRequest request) async {
    await _checkNetwork();
    return _run(() async {
      await remoteDataSource.resendOtp(request);
      return 'OTP sent successfully';
    });
  }

  @override
  Future<String> forgotPassword(ForgotPasswordRequest request) async {
    await _checkNetwork();
    return _run(() async {
      await remoteDataSource.forgotPassword(request);
      return 'Password reset OTP sent successfully';
    });
  }

  @override
  Future<String> resetPassword(ResetPasswordRequest request) async {
    await _checkNetwork();
    return _run(() async {
      await remoteDataSource.resetPassword(request);
      return 'Password reset successfully';
    });
  }

  @override
  Future<String> logout() async {
    return _run(() async {
      final refreshToken = await tokenProvider.getRefreshToken();
      // Best-effort: notify the server only when online.
      // Local token clearing always happens regardless of network state.
      if (await networkInfo.isConnected) {
        try {
          await remoteDataSource.logout(refreshToken);
        } catch (_) {
          // Ignore API errors — local logout still proceeds.
        }
      }
      await tokenProvider.clear();
      return 'Logged out successfully';
    });
  }
}
