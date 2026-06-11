import 'package:chat_user/core/di/injection_container.dart' as di;
import 'package:chat_user/core/networking/interceptors/token_provider.dart';
import 'package:chat_user/core/routes/routes_names.dart';
import 'package:chat_user/core/services/socket_service.dart';
import 'package:chat_user/features/auth/presentation/bloc/auth_bloc/auth_bloc.dart';
import 'package:chat_user/features/auth/presentation/bloc/auth_bloc/auth_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

/// Shell for the main app: bottom nav (Chats, Profile), shared blocs, presence lifecycle.
class MainShell extends StatefulWidget {
  const MainShell({
    super.key,
    required this.navigationShell,
  });

  final StatefulNavigationShell navigationShell;

  @override
  State<MainShell> createState() => _MainShellState();
}

class _MainShellState extends State<MainShell> with WidgetsBindingObserver {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    _connectSocketIfNeeded();
  }

  Future<void> _connectSocketIfNeeded() async {
    final token = await di.sl<TokenProvider>().getAccessToken();
    if (token != null && token.isNotEmpty) {
      di.sl<SocketService>().connect(token);
    }
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    switch (state) {
      case AppLifecycleState.resumed:
        break;
      case AppLifecycleState.paused:
      case AppLifecycleState.detached:
      case AppLifecycleState.hidden:
        break;
      case AppLifecycleState.inactive:
        break;
    }
  }
  
  @override
  Widget build(BuildContext context) {
    return BlocListener<AuthBloc, AuthState>(
      listener: (context, state) {
        state.whenOrNull(
          unauthenticated: () => context.go(RoutesNames.login),
        );
      },
      child: Scaffold(
        body: widget.navigationShell,
        bottomNavigationBar: BottomNavigationBar(
          items: const [
            BottomNavigationBarItem(
              icon: Icon(Icons.chat_bubble_outline),
              label: 'Chats',
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.person_outline),
              label: 'Profile',
            ),
          ],
          currentIndex: widget.navigationShell.currentIndex,
          onTap: (int index) => widget.navigationShell.goBranch(
            index,
            initialLocation: index == widget.navigationShell.currentIndex,
          ),
        ),
      ),
    );
  }
}
