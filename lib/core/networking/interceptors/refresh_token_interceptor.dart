import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:chat_user/core/networking/interceptors/token_provider.dart';

class RefreshTokenInterceptor extends Interceptor {
  final Dio dio;
  final TokenProvider tokenProvider;
  final String refreshEndpoint;

  bool _isRefreshing = false;
  final List<Function()> _queue = [];

  RefreshTokenInterceptor({
    required this.dio,
    required this.tokenProvider,
    required this.refreshEndpoint,
  });

  @override
  void onError(DioException err, ErrorInterceptorHandler handler) async {
    if (err.response?.statusCode != 401) {
      return handler.next(err);
    }

    final refreshToken = await tokenProvider.getRefreshToken();
    if (refreshToken == null) {
      return handler.reject(err);
    }

    if (_isRefreshing) {
      // Capture requestOptions now; patch the header when the token is ready.
      final options = err.requestOptions;
      _queue.add(() async {
        final token = await tokenProvider.getAccessToken();
        options.headers['Authorization'] = 'Bearer $token';
        final response = await dio.fetch(options);
        handler.resolve(response);
      });
      return;
    }

    _isRefreshing = true;

    try {
      final response = await dio.post(
        refreshEndpoint,
        data: {'refreshToken': refreshToken},
      );

      final newAccessToken = response.data['accessToken'] as String;
      // Backend may not rotate the refresh token — fall back to the existing one.
      final newRefreshToken =
          (response.data['refreshToken'] as String?) ?? refreshToken;

      await tokenProvider.saveTokens(
        accessToken: newAccessToken,
        refreshToken: newRefreshToken,
      );

      _isRefreshing = false;

      for (final retry in _queue) {
        await retry();
      }
      _queue.clear();

      // Patch the stale Authorization header before replaying the request.
      err.requestOptions.headers['Authorization'] = 'Bearer $newAccessToken';
      final retryResponse = await dio.fetch(err.requestOptions);
      handler.resolve(retryResponse);
    } catch (e) {
      _isRefreshing = false;
      _queue.clear();
      debugPrint('[RefreshTokenInterceptor] token refresh failed: $e');
      await tokenProvider.clear();
      handler.reject(err);
    }
  }
}
