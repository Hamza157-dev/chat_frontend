class ApiConstants {
  /// REST API base URL. Set via --dart-define-from-file=.env.json
  static const String baseUrl = String.fromEnvironment(
    'BASE_URL',
    defaultValue: 'http://localhost:3000/api',
  );

  /// Socket.io base URL (same host/port as API, no /api path).
  static const String socketIoBaseUrl = String.fromEnvironment(
    'SOCKET_IO_BASE_URL',
    defaultValue: 'http://localhost:3000',
  );
} 

class ApiEndPoints {
  // -------------------- Auth (no token) --------------------
  static const String login = '/auth/login';
  static const String register = '/auth/register';
  static const String verifyEmail = '/auth/verify-email';
  static const String resendOtp = '/auth/resend-otp';
  static const String forgotPassword = '/auth/forgot-password';
  static const String resetPassword = '/auth/reset-password';
  static const String refreshToken = '/auth/refresh-token';
  static const String logout = '/auth/logout';
  static const String logoutAll = '/auth/logout-all';

  // -------------------- Users --------------------
  static const String userMe = '/users/me';
  static const String userMeAvatar = '/users/me/avatar';
  static const String registerFcmToken = '/users/me/fcm-token';
  static const String users = '/users';
  static String userById(String userId) => '/users/$userId';

  // -------------------- Chats --------------------
  static const String chats = '/chats';
  static const String chatsGroup = '/chats/group';
  static String getChatById(String chatId) => '/chats/$chatId';
  static String updateChat(String chatId) => '/chats/$chatId';
  static String deleteChat(String chatId) => '/chats/$chatId';
  static String chatMembers(String chatId) => '/chats/$chatId/members';
  static String chatMember(String chatId, String userId) =>
      '/chats/$chatId/members/$userId';
  static String chatLeave(String chatId) => '/chats/$chatId/leave';

  // -------------------- Messages --------------------
  static const String messages = '/messages';
  static const String messagesUnreadCount = '/messages/unread/count';
  static String messagesByChat(String chatId) => '/messages/$chatId';
  static String messageById(String messageId) => '/messages/$messageId';
  static String messagesReadAll(String chatId) => '/messages/chat/$chatId/read-all';

  // -------------------- Files --------------------
  static const String filesUpload = '/files/upload';
  static String fileById(String fileId) => '/files/$fileId';
  static String fileDownload(String fileId) => '/files/$fileId/download';

  // -------------------- Presence --------------------
  static String checkPresence(String userId) => '/presence/$userId/status';
  static String lastSeen(String userId) => '/presence/$userId/last-seen';

  // -------------------- Notifications --------------------
  static const String notifications = '/notifications';
  static String notificationRead(String id) => '/notifications/$id/read';

}
