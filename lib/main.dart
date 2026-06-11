import 'package:chat_user/core/routes/app_router.dart';
import 'package:chat_user/core/services/auth_service.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:chat_user/core/services/fcm_service.dart';
import 'package:chat_user/core/services/notification_service.dart';
import 'package:chat_user/features/auth/domain/repositories/auth_repository.dart';
import 'package:chat_user/features/auth/presentation/bloc/app_bloc/app_bloc.dart';
import 'package:chat_user/features/auth/presentation/bloc/auth_bloc/auth_bloc.dart';
import 'package:chat_user/features/chat/presentation/bloc/chat_bloc.dart';
import 'package:chat_user/features/profile/presentation/bloc/profile_bloc.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter/foundation.dart';
import 'package:chat_user/core/di/injection_container.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'core/themes/app_theme.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  if (!kIsWeb) {
    try {
      await Firebase.initializeApp();
    } catch (e, st) {
      debugPrint('Firebase.initializeApp failed: $e');
      debugPrint(st.toString());
      // Continue so app still shows (e.g. missing GoogleService-Info.plist)
    }
  }

  await Hive.initFlutter();
  await Future.wait([
    Hive.openBox<String>('app_chats'),
    Hive.openBox<String>('app_messages'),
    Hive.openBox<String>('app_profile'),
  ]);
  await setupDI();
  runApp(const MyApp());
  _postAppInit();
}

Future<void> _postAppInit() async {
  try {
    if (kIsWeb) return;

    await NotificationService.instance.init();
    await FcmService.instance.init();

    FcmService.instance.onTokenRefresh.listen((newToken) async {
      try {
        final authRepository = sl<AuthRepository>();
        await authRepository.registerFcmToken(newToken);
      } catch (_) {}
    });
  } catch (e, st) {
    debugPrint('Post-app init (FCM/Notifications) failed: $e');
    debugPrint(st.toString());
  }
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(
          create: (context) => AppBloc(authService: sl<AuthService>()),
        ),
        BlocProvider(create: (context) => sl<AuthBloc>()),
        BlocProvider(create: (context) => sl<ChatBloc>()),
        BlocProvider(create: (context) => sl<ProfileBloc>()),
      ],
      child: MaterialApp.router(
        title: 'Chat',
        theme: AppTheme.light,
        darkTheme: AppTheme.dark,
        routerConfig: AppRouter.router,
        scaffoldMessengerKey: sl<GlobalKey<ScaffoldMessengerState>>(),
        debugShowCheckedModeBanner: false,
      ),
    );
  }
}