import 'package:flutter/material.dart';
import '../models/user_model.dart';
import '../core/services/auth_service.dart';

class AuthProvider extends ChangeNotifier {
  final AuthService _authService = AuthService();

  User? _currentUser;
  String? _currentEmail;
  bool _isLoading = false;

  /// GETTERS
  User? get currentUser => _currentUser;
  String? get currentEmail => _currentEmail;
  bool get isLoading => _isLoading;

  bool get isAdmin => _currentUser?.role == 'Admin';
  bool get isKaryawan => _currentUser?.role == 'Karyawan';
  bool get isAuthenticated => _currentUser != null;

  /// LOGIN
  Future<bool> login(String email, String password) async {
    _isLoading = true;
    notifyListeners();

    final user = await _authService.login(email, password);

    if (user != null) {
      _currentUser = user;
      _currentEmail = email;
      _isLoading = false;
      notifyListeners();
      return true;
    }

    _isLoading = false;
    notifyListeners();
    return false;
  }

  /// UPDATE PROFILE NAME ONLY (Lama - Masih bisa disimpan jika perlu)
  void updateProfileName(String newName) {
    if (_currentUser == null) return;
    _currentUser = _currentUser!.copyWith(name: newName);
    notifyListeners();
  }

  /// UPDATE PROFILE FULL (PERBAIKAN: Ditambah Future & Async)
  Future<void> updateProfile({
    required String name,
    required String phone,
    required String address,
    required String role,
  }) async {
    if (_currentUser == null) return;

    _isLoading = true;
    notifyListeners();

    try {
      // Jika kamu punya API service untuk update, panggil di sini:
      // await _authService.updateProfileApi(name, phone, address);

      // Update state lokal menggunakan copyWith
      _currentUser = _currentUser!.copyWith(
        name: name,
        phone: phone,
        address: address,
      );

      _isLoading = false;
      notifyListeners();
    } catch (e) {
      _isLoading = false;
      notifyListeners();
      rethrow; // Lempar eror agar bisa ditangkap oleh UI (SnackBar)
    }
  }

  /// CHANGE PASSWORD
  Future<bool> changePassword(
    String currentPassword,
    String newPassword,
  ) async {
    if (_currentEmail == null) return false;

    final success = await _authService.changePassword(
      _currentEmail!,
      currentPassword,
      newPassword,
    );

    notifyListeners();
    return success;
  }

  /// LOGOUT
  Future<void> logout() async {
    await _authService.logout();
    _currentUser = null;
    _currentEmail = null;
    notifyListeners();
  }
}