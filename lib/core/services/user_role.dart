/// User roles in the system
///
/// Note: Guest users are handled on the frontend side and don't have a backend role.
/// This app is user-only; all API roles are normalized to USER.
enum UserRole {
  /// User role - regular app user
  user('USER');

  final String value;

  const UserRole(this.value);

  /// Create UserRole from string value (from JWT or API).
  /// Normalizes service_provider, admin, and unknown values to USER for compatibility.
  static UserRole fromString(String? role) {
    if (role == null || role.isEmpty) {
      return UserRole.user;
    }
    switch (role.toUpperCase()) {
      case 'USER':
        return UserRole.user;
      default:
        return UserRole.user; // service_provider, admin, etc. → USER
    }
  }
}
