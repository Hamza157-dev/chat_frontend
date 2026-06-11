import 'package:chat_user/core/networking/interceptors/token_provider.dart';
import 'package:chat_user/core/networking/network_info/network_info.dart';
import 'package:chat_user/core/networking/error/api_error_type.dart';
import 'package:chat_user/core/networking/error/api_exception.dart';
import 'package:chat_user/features/auth/domain/entities/user_entity.dart';
import 'package:chat_user/features/auth/domain/repositories/auth_repository.dart';
import 'package:chat_user/features/profile/domain/repositories/profile_repository.dart';

/// Global authentication service that manages user session state
/// This service maintains a global "isAuthenticated" state and handles
/// authentication checks, token refresh, and logout
class AuthService {
  final TokenProvider _tokenProvider;
  final AuthRepository _authRepository;
  final ProfileRepository _profileRepository;
  final NetworkInfo _networkInfo;

  bool _isAuthenticated = false;
  UserEntity? _currentUser;

  AuthService({
    required TokenProvider tokenProvider,
    required AuthRepository authRepository,
    required ProfileRepository profileRepository,
    required NetworkInfo networkInfo,
  }) : _tokenProvider = tokenProvider,
       _authRepository = authRepository,
       _profileRepository = profileRepository,
       _networkInfo = networkInfo;

  /// Get current authentication state
  bool get isAuthenticated => _isAuthenticated;

  /// Check if user has a valid refresh token stored
  Future<bool> hasRefreshToken() async {
    final refreshToken = await _tokenProvider.getRefreshToken();
    return refreshToken != null && refreshToken.isNotEmpty;
  }

  /// Check authentication status and attempt to refresh token if available
  /// Returns true if user is authenticated, false otherwise
  ///
  /// Handles offline scenarios: if no internet but tokens exist, allows offline access
  /// Only clears tokens on actual authentication failures (401, expired), not network errors
  Future<bool> checkAuthentication() async {
    // Check if refresh token exists
    if (!await hasRefreshToken()) {
      _isAuthenticated = false;
      return false;
    }

    // Check network connectivity first
    final isConnected = await _networkInfo.isConnected;

    // If no internet but tokens exist, allow offline access
    // Don't clear tokens - user might have valid tokens, just can't verify right now
    if (!isConnected) {
      _isAuthenticated = true;
      return true;
    }

    // Attempt to refresh token (only if we have internet)
    try {
      await _authRepository.refreshToken();

      // If refresh succeeds, user is authenticated - fetch current user for the session
      _isAuthenticated = true;
      try {
        final user = await _profileRepository.getProfile();
        _currentUser = user;
      } catch (_) {
        // Keep authenticated; profile may be refetched on next full login
      }
      return true;
    } on ApiException catch (e) {
      // Only clear tokens on actual authentication failures
      // Network/timeout errors should not clear tokens
      if (e.type == ApiErrorType.unauthorized ||
          e.type == ApiErrorType.forbidden) {
        // Token is invalid or expired - clear tokens
        _isAuthenticated = false;
        await logout();
        return false;
      }

      // For network/timeout errors, allow offline access
      // User might have valid tokens, just can't verify right now
      _isAuthenticated = true;
      return true;
    } catch (e) {
      // Unknown error - be conservative and allow offline access
      // Don't clear tokens on unknown errors
      _isAuthenticated = true;
      return true;
    }
  }

  /// Set authentication state (called after successful login/register)
  Future<void> setAuthenticated({UserEntity? user}) async {
    _isAuthenticated = true;
    if (user != null) {
      _currentUser = user;
    }
  }

  /// Get current user — returns cached value, or fetches from profile API
  /// when the user is authenticated but _currentUser was never populated
  /// (e.g. offline relaunch where checkAuthentication() skipped getProfile).
  Future<UserEntity?> getCurrentUser() async {
    if (_currentUser != null) return _currentUser;
    if (!_isAuthenticated) return null;
    try {
      final user = await _profileRepository.getProfile();
      _currentUser = user;
      return user;
    } catch (_) {
      return null;
    }
  }

  /// Logout user - clears tokens and sets authenticated to false
  Future<void> logout() async {
    _isAuthenticated = false;
    _currentUser = null;
    await _tokenProvider.clear();
  }

  /// Clear authentication state without clearing tokens
  /// (Useful when you want to keep tokens but mark as logged out)
  void clearAuthenticationState() {
    _isAuthenticated = false;
    _currentUser = null;
  }
}
