import 'package:chat_user/core/services/auth_service.dart';
import 'package:chat_user/core/services/error_display_service.dart';
import 'package:chat_user/core/services/socket_service.dart';
import 'package:chat_user/features/auth/data/datasources/auth_remote_data_source.dart';
import 'package:chat_user/features/auth/data/repositories/auth_repository_impl.dart';
import 'package:chat_user/features/auth/domain/repositories/auth_repository.dart';
import 'package:chat_user/features/auth/presentation/bloc/app_bloc/app_bloc.dart';
import 'package:chat_user/features/auth/presentation/bloc/auth_bloc/auth_bloc.dart';
import 'package:chat_user/features/chat/data/datasources/chat_local_data_source.dart';
import 'package:chat_user/features/chat/data/datasources/chat_remote_data_source.dart';
import 'package:chat_user/features/chat/data/repositories/chat_repository_impl.dart';
import 'package:chat_user/features/chat/domain/repositories/chat_repository.dart';
import 'package:chat_user/features/chat/presentation/bloc/chat_bloc.dart';
import 'package:chat_user/features/messages/data/datasources/message_local_data_source.dart';
import 'package:chat_user/features/messages/data/datasources/message_remote_data_source.dart';
import 'package:chat_user/features/messages/data/datasources/presence_remote_data_source.dart';
import 'package:chat_user/features/messages/data/repositories/message_repository_impl.dart';
import 'package:chat_user/features/messages/domain/repositories/message_repository.dart';
import 'package:chat_user/features/profile/data/datasources/profile_local_data_source.dart';
import 'package:chat_user/features/profile/data/datasources/profile_remote_data_source.dart';
import 'package:chat_user/features/profile/data/repositories/profile_repository_impl.dart';
import 'package:chat_user/features/profile/domain/repositories/profile_repository.dart';
import 'package:chat_user/features/profile/presentation/bloc/profile_bloc.dart';
import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:get_it/get_it.dart';
import 'package:hive/hive.dart';
import 'package:chat_user/core/constants/api_constants.dart';
import 'package:chat_user/core/networking/dio_client.dart';
import 'package:chat_user/core/networking/interceptors/logging_interceptor.dart';
import 'package:chat_user/core/networking/interceptors/auth_interceptor.dart';
import 'package:chat_user/core/networking/interceptors/refresh_token_interceptor.dart';
import 'package:chat_user/core/networking/interceptors/token_provider.dart';
import 'package:chat_user/core/networking/interceptors/token_provider_impl.dart';
import 'package:chat_user/core/networking/network_info/network_info.dart';
import 'package:chat_user/core/networking/network_info/network_info_impl.dart';
import 'package:chat_user/core/storage/secure/secure_storage.dart';
import 'package:chat_user/core/storage/secure/secure_storage_impl.dart';

final sl = GetIt.instance;

Future<void> setupDI() async {
  // -------------------- ERROR DISPLAY (global SnackBar) --------------------
  sl.registerSingleton<GlobalKey<ScaffoldMessengerState>>(
    GlobalKey<ScaffoldMessengerState>(),
  );
  sl.registerLazySingleton<ErrorDisplayService>(
    () => ErrorDisplayService(sl<GlobalKey<ScaffoldMessengerState>>()),
  );

  // -------------------- STORAGE --------------------
  sl.registerLazySingleton<FlutterSecureStorage>(
    () => const FlutterSecureStorage(),
  );

  sl.registerLazySingleton<SecureStorage>(
    () => SecureStorageImpl(sl<FlutterSecureStorage>()),
  );

  // -------------------- NETWORKING --------------------
  sl.registerLazySingleton<Connectivity>(() => Connectivity());

  sl.registerLazySingleton<NetworkInfo>(
    () => NetworkInfoImpl(sl<Connectivity>()),
  );

  sl.registerLazySingleton<TokenProvider>(
    () => TokenProviderImpl(sl<SecureStorage>()),
  );

  sl.registerLazySingleton<DioClient>(() {
    final tokenProvider = sl<TokenProvider>();
    // This Dio is used exclusively by RefreshTokenInterceptor for the
    // refresh-token call. It must have NO auth/refresh interceptors to
    // avoid an infinite retry loop, but logging is fine.
    final dio = Dio(BaseOptions(baseUrl: ApiConstants.baseUrl))
      ..interceptors.add(AppLoggingInterceptor());

    return DioClient(
      interceptors: [
        AuthInterceptor(tokenProvider),
        RefreshTokenInterceptor(
          dio: dio,
          tokenProvider: tokenProvider,
          refreshEndpoint: ApiEndPoints.refreshToken,
        ),
        AppLoggingInterceptor(),
      ],
    );
  });

  // -------------------- AUTH FEATURE --------------------
  sl.registerLazySingleton<AuthRemoteDataSource>(
    () => AuthRemoteDataSourceImpl(sl<DioClient>()),
  );

  sl.registerLazySingleton<AuthRepository>(
    () => AuthRepositoryImpl(
      remoteDataSource: sl<AuthRemoteDataSource>(),
      networkInfo: sl<NetworkInfo>(),
      tokenProvider: sl<TokenProvider>(),
    ),
  );

  sl.registerFactory<AuthBloc>(
    () => AuthBloc(
      authRepository: sl<AuthRepository>(),
      authService: sl<AuthService>(),
      errorDisplayService: sl<ErrorDisplayService>(),
      socketService: sl<SocketService>(),
    ),
  );

  // -------------------- LOCAL CACHES (Hive) --------------------
  // Boxes are opened in main.dart before setupDI() is called.
  sl.registerLazySingleton<ChatLocalDataSource>(
    () => ChatLocalDataSourceImpl(Hive.box<String>('app_chats')),
  );

  sl.registerLazySingleton<MessageLocalDataSource>(
    () => MessageLocalDataSourceImpl(Hive.box<String>('app_messages')),
  );

  sl.registerLazySingleton<ProfileLocalDataSource>(
    () => ProfileLocalDataSourceImpl(Hive.box<String>('app_profile')),
  );

  // -------------------- PROFILE FEATURE --------------------
  sl.registerLazySingleton<ProfileRemoteDataSource>(
    () => ProfileRemoteDataSourceImpl(sl<DioClient>()),
  );

  sl.registerLazySingleton<ProfileRepository>(
    () => ProfileRepositoryImpl(
      remoteDataSource: sl<ProfileRemoteDataSource>(),
      localDataSource: sl<ProfileLocalDataSource>(),
      networkInfo: sl<NetworkInfo>(),
    ),
  );

  sl.registerFactory<ProfileBloc>(
    () => ProfileBloc(
      profileRepository: sl<ProfileRepository>(),
      errorDisplayService: sl<ErrorDisplayService>(),
    ),
  );

  // -------------------- CHAT FEATURE --------------------
  sl.registerLazySingleton<ChatRemoteDataSource>(
    () => ChatRemoteDataSourceImpl(sl<DioClient>()),
  );

  sl.registerLazySingleton<ChatRepository>(
    () => ChatRepositoryImpl(
      remoteDataSource: sl<ChatRemoteDataSource>(),
      localDataSource: sl<ChatLocalDataSource>(),
      networkInfo: sl<NetworkInfo>(),
    ),
  );

  sl.registerFactory<ChatBloc>(
    () => ChatBloc(
      chatRepository: sl<ChatRepository>(),
      errorDisplayService: sl<ErrorDisplayService>(),
      networkInfo: sl<NetworkInfo>(),
      socketService: sl<SocketService>(),
    ),
  );

  // -------------------- AUTH SERVICE --------------------
  sl.registerLazySingleton<AuthService>(
    () => AuthService(
      tokenProvider: sl<TokenProvider>(),
      authRepository: sl<AuthRepository>(),
      profileRepository: sl<ProfileRepository>(),
      networkInfo: sl<NetworkInfo>(),
    ),
  );

  // -------------------- APP BLOC --------------------
  sl.registerFactory<AppBloc>(() => AppBloc(authService: sl<AuthService>()));

  // -------------------- SOCKET --------------------
  sl.registerLazySingleton<SocketService>(() => SocketService());

  // -------------------- MESSAGES FEATURE --------------------
  sl.registerLazySingleton<MessageRemoteDataSource>(
    () => MessageRemoteDataSourceImpl(sl<DioClient>()),
  );

  sl.registerLazySingleton<PresenceRemoteDataSource>(
    () => PresenceRemoteDataSourceImpl(sl<DioClient>()),
  );

  sl.registerLazySingleton<MessageRepository>(
    () => MessageRepositoryImpl(
      remoteDataSource: sl<MessageRemoteDataSource>(),
      localDataSource: sl<MessageLocalDataSource>(),
      networkInfo: sl<NetworkInfo>(),
    ),
  );
}
