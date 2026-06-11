abstract class UserCache {
  Future<void> saveUser(Map<String, dynamic> json);
  Future<Map<String, dynamic>?> getUser();
  Future<void> clear();
}