import 'package:chat_user/core/networking/interceptors/token_provider.dart';
import 'package:chat_user/core/storage/secure/secure_storage.dart';

class TokenProviderImpl implements TokenProvider {
  final SecureStorage secureStorage;

  TokenProviderImpl(this.secureStorage);

  @override
  Future<String?> getAccessToken() async {
    return await secureStorage.getAccessToken();
  }

  @override
  Future<String?> getRefreshToken() async {
    return await secureStorage.getRefreshToken();
  }

  @override
  Future<void> saveTokens({
    required String accessToken,
    required String refreshToken,
  }) async {
    await secureStorage.saveAccessToken(accessToken);
    await secureStorage.saveRefreshToken(refreshToken);
  }

  @override
  Future<void> clear() async {
    await secureStorage.clear();
  }
}
