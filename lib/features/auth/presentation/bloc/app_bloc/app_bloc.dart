import 'package:chat_user/features/auth/presentation/bloc/app_bloc/app_event.dart';
import 'package:chat_user/features/auth/presentation/bloc/app_bloc/app_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:chat_user/core/services/auth_service.dart';

class AppBloc extends Bloc<AppEvent, AppState> {
  final AuthService authService;

  AppBloc({required this.authService}) : super(const AppState.initial()) {
    on<CheckAuthentication>(_onCheckAuthentication);
    on<Logout>(_onLogout);
  }

  Future<void> _onCheckAuthentication(
    CheckAuthentication event,
    Emitter<AppState> emit,
  ) async {
    emit(const AppState.checking());

    try {
      final isAuthenticated = await authService.checkAuthentication();

      if (isAuthenticated) {
        emit(const AppState.authenticated());
      } else {
        emit(const AppState.unauthenticated());
      }
    } catch (e) {
      emit(const AppState.unauthenticated());
    }
  }

  Future<void> _onLogout(Logout event, Emitter<AppState> emit) async {
    await authService.logout();
    emit(const AppState.unauthenticated());
  }
}
