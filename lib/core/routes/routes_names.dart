class RoutesNames {
  // Auth routes
  static const String login = '/login';
  static const String register = '/register';
  static const String verifyEmail = '/verify-email';
  static const String forgotPassword = '/forgot-password';
  static const String resetPassword = '/reset-password';

  static const String splash = '/splash';

  // Main app (shell)
  static const String chats = '/chats';
  static const String profile = '/profile';

  static String conversation(String chatId) => '/chats/$chatId';

  static String chatInfo(String chatId) => '/chats/$chatId/info';
}