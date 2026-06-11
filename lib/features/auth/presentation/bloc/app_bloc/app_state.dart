import 'package:freezed_annotation/freezed_annotation.dart';

part 'app_state.freezed.dart';

@freezed
class AppState with _$AppState {
  const factory AppState.initial() = AppInitial;
  const factory AppState.checking() = AppChecking;
  const factory AppState.authenticated() = AppAuthenticated;
  const factory AppState.unauthenticated() = AppUnauthenticated;
}
