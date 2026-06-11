import 'package:chat_user/core/networking/error/api_exception.dart';
import 'package:chat_user/core/services/auth_service.dart';
import 'package:chat_user/core/services/error_display_service.dart';
import 'package:chat_user/core/services/socket_service.dart';
import 'package:chat_user/core/services/fcm_service.dart';
import 'package:chat_user/features/auth/data/models/forgot_password_request.dart';
import 'package:chat_user/features/auth/data/models/login_request.dart';
import 'package:chat_user/features/auth/data/models/register_request.dart';
import 'package:chat_user/features/auth/data/models/resend_otp_request.dart';
import 'package:chat_user/features/auth/data/models/reset_password_request.dart';
import 'package:chat_user/features/auth/data/models/verify_email_request.dart';
import 'package:chat_user/features/auth/domain/repositories/auth_repository.dart';
import 'package:chat_user/features/auth/presentation/bloc/auth_bloc/auth_event.dart';
import 'package:chat_user/features/auth/presentation/bloc/auth_bloc/auth_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class AuthBloc extends Bloc<AuthEvent, AuthState> {
  final AuthRepository authRepository;
  final AuthService authService;
  final ErrorDisplayService errorDisplayService;
  final SocketService socketService;

  AuthBloc({
    required this.authRepository,
    required this.authService,
    required this.errorDisplayService,
    required this.socketService,
  }) : super(const AuthState.initial()) {
    on<LoginEvent>(_onLogin);
    on<RegisterEvent>(_onRegister);
    on<VerifyEmailEvent>(_onVerifyEmail);
    on<ResendOtpEvent>(_onResendOtp);
    on<ForgotPasswordEvent>(_onForgotPassword);
    on<ResetPasswordEvent>(_onResetPassword);
    on<LogoutEvent>(_onLogout);
  }

  Future<void> _onLogin(LoginEvent event, Emitter<AuthState> emit) async {
    emit(const AuthState.loading());

    try {
      final user = await authRepository.login(
        LoginRequest(email: event.email, password: event.password),
      );
      // Register FCM token after successful login
      await _registerFcmTokenIfAvailable();
      await authService.setAuthenticated(user: user);

      emit(AuthState.authenticated(user: user));
    } catch (e) {
      errorDisplayService.showError(e);
      emit(
        AuthState.error(message: e is ApiException ? e.message : e.toString()),
      );
    }
  }

  Future<void> _onRegister(RegisterEvent event, Emitter<AuthState> emit) async {
    emit(const AuthState.loading());

    try {
      final user = await authRepository.register(
        RegisterRequest(
          email: event.email,
          password: event.password,
          username: event.username,
          phone: event.phone,
        ),
      );

      // Registration doesn't return tokens - user must verify email first
      // Don't set authenticated state or register FCM token yet
      // Just emit authenticated state to navigate to verification page
      // The user will be fully authenticated after email verification
      emit(AuthState.authenticated(user: user));
    } catch (e) {
      errorDisplayService.showError(e);
      emit(
        AuthState.error(message: e is ApiException ? e.message : e.toString()),
      );
    }
  }

  Future<void> _onVerifyEmail(
    VerifyEmailEvent event,
    Emitter<AuthState> emit,
  ) async {
    emit(const AuthState.loading());

    try {
      final user = await authRepository.verifyEmail(
        VerifyEmailRequest(email: event.email, code: event.code),
      );

      await authService.setAuthenticated(user: user);
      await _registerFcmTokenIfAvailable();
      emit(AuthState.authenticated(user: user));
    } catch (e) {
      errorDisplayService.showError(e);
      emit(
        AuthState.error(message: e is ApiException ? e.message : e.toString()),
      );
    }
  }

  Future<void> _onResendOtp(
    ResendOtpEvent event,
    Emitter<AuthState> emit,
  ) async {
    emit(const AuthState.loading());

    try {
      await authRepository.resendOtp(ResendOtpRequest(email: event.email));
      emit(const AuthState.success(message: 'OTP sent successfully'));
    } catch (e) {
      errorDisplayService.showError(e);
      emit(
        AuthState.error(message: e is ApiException ? e.message : e.toString()),
      );
    }
  }

  Future<void> _onForgotPassword(
    ForgotPasswordEvent event,
    Emitter<AuthState> emit,
  ) async {
    emit(const AuthState.loading());

    try {
      await authRepository.forgotPassword(
        ForgotPasswordRequest(email: event.email),
      );
      emit(const AuthState.success(message: 'Password reset email sent'));
    } catch (e) {
      errorDisplayService.showError(e);
      emit(
        AuthState.error(message: e is ApiException ? e.message : e.toString()),
      );
    }
  }

  Future<void> _onResetPassword(
    ResetPasswordEvent event,
    Emitter<AuthState> emit,
  ) async {
    emit(const AuthState.loading());

    try {
      await authRepository.resetPassword(
        ResetPasswordRequest(
          email: event.email,
          code: event.code,
          password: event.password,
        ),
      );
      emit(const AuthState.success(message: 'Password reset successfully'));
    } catch (e) {
      errorDisplayService.showError(e);
      emit(
        AuthState.error(message: e is ApiException ? e.message : e.toString()),
      );
    }
  }

  Future<void> _onLogout(LogoutEvent event, Emitter<AuthState> emit) async {
    emit(const AuthState.loading());

    try {
      socketService.disconnect();
      final message = await authRepository.logout();
      await authService.logout();
      emit(AuthState.success(message: message));
      emit(const AuthState.unauthenticated());
    } catch (e) {
      errorDisplayService.showError(e);
      emit(
        AuthState.error(message: e is ApiException ? e.message : e.toString()),
      );
    }
  }

  // / Register FCM token with backend if available
  Future<void> _registerFcmTokenIfAvailable() async {
    try {
      final fcmToken = await FcmService.instance.getToken();
      if (fcmToken != null && fcmToken.isNotEmpty) {
        await authRepository.registerFcmToken(fcmToken);
      }
    } catch (e) {
      // Silently fail - FCM token registration is not critical
      // Log error if needed
    }
  }
}
