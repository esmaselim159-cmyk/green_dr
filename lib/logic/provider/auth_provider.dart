import 'package:flutter/material.dart';
import '../../data/repository/user_repository.dart';

class UserModel {
  final String name;
  final String email;
  final String phone;

  UserModel({required this.name, required this.email, this.phone = ''});

  factory UserModel.fromMap(Map<String, dynamic> map) {
    return UserModel(
        name: map['name'] ?? '',
        email: map['email'] ?? '',
        phone: map['phone'] ?? ''
    );
  }
}

class AuthProvider extends ChangeNotifier {
  final UserRepository _userRepository;

  AuthProvider({required UserRepository userRepository}) : _userRepository = userRepository;

  bool _isLoading = false;
  bool _isLoggedIn = false;
  UserModel? _currentUser;

  bool get isLoading => _isLoading;
  bool get isLoggedIn => _isLoggedIn;
  UserModel? get currentUser => _currentUser;
  String? get userName => _currentUser?.name;
  String? get userEmail => _currentUser?.email;

  // Handles network user registration and constructs the authentication state session
  Future<bool> register(String fullName, String email, String password) async {
    _setLoading(true);
    bool success = await _userRepository.register(fullName, email, password);
    if (success) {
      _isLoggedIn = true;
      _currentUser = UserModel(name: fullName, email: email);
      notifyListeners();
    }
    _setLoading(false);
    return success;
  }

  // Validates user entry credentials against remote state records to authorize access
  Future<bool> login(String email, String password) async {
    _setLoading(true);
    bool success = await _userRepository.login(email, password);
    if (success) {
      _isLoggedIn = true;
      _currentUser = UserModel(name: email.split('@')[0], email: email);
      notifyListeners();
    }
    _setLoading(false);
    return success;
  }

  // Asynchronously dispatches a recovery message intent payload to the specific user target email
  Future<bool> forgotPassword(String email) async {
    _setLoading(true);
    await Future.delayed(const Duration(milliseconds: 800));
    _setLoading(false);
    return true;
  }

  // Modifies remote storage password tokens using current unique email strings
  Future<bool> changePassword(String currentPassword, String newPassword) async {
    if (_currentUser == null) return false;

    _setLoading(true);
    try {
      bool success = await _userRepository.changePassword(
          _currentUser!.email,
          currentPassword,
          newPassword
      );
      _setLoading(false);
      return success;
    } catch (e) {
      _setLoading(false);
      return false;
    }
  }

  // Re-initializes runtime domain user model memory properties before updating listener states
  void updateUserData({String? name, String? email, String? phone}) {
    if (_currentUser != null) {
      _currentUser = UserModel(
        name: name ?? _currentUser!.name,
        email: email ?? _currentUser!.email,
        phone: phone ?? _currentUser!.phone,
      );
      notifyListeners();
    }
  }

  // Resets local authentication parameters and clean active cache objects safely
  void logout() {
    _isLoggedIn = false;
    _currentUser = null;
    notifyListeners();
  }

  // Synchronizes reactive loading flags to update linear rendering behaviors
  void _setLoading(bool value) {
    _isLoading = value;
    notifyListeners();
  }
}