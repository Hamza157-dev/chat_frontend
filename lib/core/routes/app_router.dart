import 'package:chat_user/core/di/injection_container.dart' as di;
import 'package:chat_user/core/presentation/main_shell.dart';
import 'package:chat_user/core/routes/routes_names.dart';
import 'package:chat_user/core/services/auth_service.dart';
import 'package:chat_user/core/services/error_display_service.dart';
import 'package:chat_user/core/networking/network_info/network_info.dart';
import 'package:chat_user/core/services/socket_service.dart';
import 'package:chat_user/features/auth/presentation/bloc/auth_bloc/auth_bloc.dart';
import 'package:chat_user/features/auth/presentation/pages/forgot_password_page.dart';
import 'package:chat_user/features/auth/presentation/pages/login_page.dart';
import 'package:chat_user/features/auth/presentation/pages/register_page.dart';
import 'package:chat_user/features/auth/presentation/pages/reset_password_page.dart';
import 'package:chat_user/features/auth/presentation/pages/splash_page.dart';
import 'package:chat_user/features/auth/presentation/pages/verify_email_page.dart';
import 'package:chat_user/features/chat/domain/entities/chat_entity.dart';
import 'package:chat_user/features/chat/presentation/pages/chat_info_page.dart';
import 'package:chat_user/features/chat/presentation/pages/chat_page.dart';
import 'package:chat_user/features/messages/data/datasources/presence_remote_data_source.dart';
import 'package:chat_user/features/messages/domain/repositories/message_repository.dart';
import 'package:chat_user/features/messages/presentation/bloc/conversation_bloc.dart';
import 'package:chat_user/features/messages/presentation/bloc/conversation_event.dart';
import 'package:chat_user/features/messages/presentation/pages/conversation_page.dart';
import 'package:chat_user/features/profile/presentation/pages/profile_page.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

class AppRouter {
  static GoRouter get router => _router;
  static final GoRouter _router = GoRouter(
    initialLocation: RoutesNames.splash,
    routes: [
      GoRoute(
        path: RoutesNames.splash,
        name: 'splash',
        builder: (context, state) => const SplashPage(),
      ),
      GoRoute(
        path: RoutesNames.login,
        name: 'login',
        builder: (context, state) => BlocProvider(
          create: (context) => di.sl<AuthBloc>(),
          child: const LoginPage(),
        ),
      ),
      GoRoute(
        path: RoutesNames.register,
        name: 'register',
        builder: (context, state) => BlocProvider(
          create: (context) => di.sl<AuthBloc>(),
          child: const RegisterPage(),
        ),
      ),
      GoRoute(
        path: RoutesNames.verifyEmail,
        name: 'verify-email',
        builder: (context, state) {
          final email = state.uri.queryParameters['email'] ?? '';
          return BlocProvider(
            create: (context) => di.sl<AuthBloc>(),
            child: VerifyEmailPage(email: email),
          );
        },
      ),
      GoRoute(
        path: RoutesNames.forgotPassword,
        name: 'forgot-password',
        builder: (context, state) => BlocProvider(
          create: (context) => di.sl<AuthBloc>(),
          child: const ForgotPasswordPage(),
        ),
      ),
      GoRoute(
        path: RoutesNames.resetPassword,
        name: 'reset-password',
        builder: (context, state) {
          final email = state.uri.queryParameters['email'] ?? '';
          final code = state.uri.queryParameters['code'] ?? '';
          return BlocProvider(
            create: (context) => di.sl<AuthBloc>(),
            child: ResetPasswordPage(email: email, code: code),
          );
        },
      ),
      StatefulShellRoute.indexedStack(
        builder: (context, state, navigationShell) => MainShell(
          navigationShell: navigationShell,
        ),
        branches: [
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: RoutesNames.chats,
                name: 'chats',
                builder: (context, state) => const ChatPage(),
                routes: [
                  GoRoute(
                    path: ':chatId',
                    name: 'conversation',
                    builder: (context, state) {
                      final chatId =
                          state.pathParameters['chatId'] ?? '';
                      final chat = state.extra as ChatEntity?;
                      return BlocProvider(
                        create: (_) => ConversationBloc(
                          chatId: chatId,
                          otherUserId: chat?.otherUserId,
                          messageRepository: di.sl<MessageRepository>(),
                          presenceRemoteDataSource:
                              di.sl<PresenceRemoteDataSource>(),
                          socketService: di.sl<SocketService>(),
                          authService: di.sl<AuthService>(),
                          errorDisplayService: di.sl<ErrorDisplayService>(),
                          networkInfo: di.sl<NetworkInfo>(),
                        )..add(ConversationEvent.loadMessages(chatId: chatId)),
                        child: ConversationPage(
                          chatId: chatId,
                          chat: chat,
                          chatName: chat?.name ??
                              (chat?.isGroup == true ? 'Group' : 'Chat'),
                          isGroup: chat?.isGroup ?? false,
                        ),
                      );
                    },
                    routes: [
                      GoRoute(
                        path: 'info',
                        name: 'chat-info',
                        builder: (context, state) {
                          final chat = state.extra as ChatEntity;
                          return ChatInfoPage(chat: chat);
                        },
                      ),
                    ],
                  ),
                ],
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: RoutesNames.profile,
                name: 'profile',
                builder: (context, state) => const ProfilePage(),
              ),
            ],
          ),
        ],
      ),
    ],
  );
}
