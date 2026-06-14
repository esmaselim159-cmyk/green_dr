import 'package:flutter/foundation.dart';
import '../dao/user_dao.dart';

class UserRepository {
  final UserDao _userDao;

  UserRepository({required UserDao userDao}) : _userDao = userDao;

  // Persists a new user record map into the local persistent storage layer
  Future<bool> register(String username, String email, String password) async {
    try {
      final userMap = {
        'username': username,
        'email': email,
        'password': password
      };
      debugPrint("📥 Registering: $userMap");
      await _userDao.createUser(userMap);
      return true;
    } catch (e) {
      debugPrint("❌ [Register Error]: $e");
      return false;
    }
  }

  // Queries local data access structures to validate matching user entry credentials
  Future<bool> login(String username, String password) async {
    try {
      final user = await _userDao.getUser(username, password);

      if (user != null) {
        debugPrint("✅ [Login Success]: User found: $username");
        return true;
      } else {
        debugPrint("⚠️ [Login Failed]: Invalid credentials for $username");
        return false;
      }
    } catch (e) {
      debugPrint("💥 [Login Exception]: $e");
      return false;
    }
  }

  // Dispatches credential modifications directly down into the underlying data access object
  Future<bool> changePassword(String email, String currentPassword, String newPassword) async {
    try {
      debugPrint("🔄 [Repository]: Initiating password change for: $email");
      return await _userDao.updatePassword(email, currentPassword, newPassword);
    } catch (e) {
      debugPrint("❌ [Repository Error]: $e");
      return false;
    }
  }
}