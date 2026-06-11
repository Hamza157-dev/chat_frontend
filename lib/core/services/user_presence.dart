/// Represents a user's presence from socket `user_status` event.
class UserPresence {
  const UserPresence({
    required this.userId,
    required this.online,
    this.lastSeen,
  });

  final String userId;
  final bool online;
  final DateTime? lastSeen;
}
