import '../../models/user_model.dart';

class AuthService {
  // Mock user data - in real app, this would come from API/database
  final List<User> _mockUsers = [
  User(
    name: 'Alma Fadillah',
    role: 'Karyawan',
    phone: '0812-3456-7890',
    address: 'Jl. Melati No.12, Bandung',
  ),
  User(
    name: 'Admin User',
    role: 'Admin',
    phone: '0812-0000-0000',
    address: 'Jakarta',
  ),
];

  // Mock credentials
  final Map<String, String> _credentials = {
    'alma@email.com': 'password123',
    'admin@gmail.com': 'admin123',
  };

  // Login method
  Future<User?> login(String email, String password) async {
    // Simulate API call delay
    await Future.delayed(const Duration(seconds: 1));

    // Check credentials
    if (_credentials[email] == password) {
      // Return user based on email
      if (email == 'admin@gmail.com') {
        return _mockUsers[1]; // Admin
      } else {
        return _mockUsers[0]; // Karyawan
      }
    }

    return null; // Invalid credentials
  }

  Future<bool> changePassword(
    String email,
    String currentPassword,
    String newPassword,
  ) async {
    await Future.delayed(const Duration(milliseconds: 500));

    if (_credentials[email] == currentPassword) {
      _credentials[email] = newPassword;
      return true;
    }

    return false;
  }

  // Logout method
  Future<void> logout() async {
    // Simulate logout process
    await Future.delayed(const Duration(milliseconds: 500));
    // In real app, clear tokens, etc.
  }

  // Check if user is authenticated
  Future<bool> isAuthenticated() async {
    // In real app, check stored token
    return false;
  }

  // Get current user
  Future<User?> getCurrentUser() async {
    // In real app, get from stored data
    return null;
  }
}