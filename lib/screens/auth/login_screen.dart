import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../providers/auth_provider.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  final _formKey = GlobalKey<FormState>();

  String _selectedRole = 'Karyawan';

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  /// 🔐 HANDLE LOGIN
  Future<void> _handleLogin() async {
    if (!_formKey.currentState!.validate()) return;

    final authProvider = context.read<AuthProvider>();

    final success = await authProvider.login(
      _emailController.text.trim().toLowerCase(),
      _passwordController.text.trim(),
    );

    if (!mounted) return;

    if (success) {
      if (authProvider.isAdmin) {
        Navigator.pushNamedAndRemoveUntil(
          context,
          '/dashboard_admin',
          (route) => false,
        );
      } else if (authProvider.isKaryawan) {
        Navigator.pushNamedAndRemoveUntil(
          context,
          '/dashboard_karyawan',
          (route) => false,
        );
      } else {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Role tidak dikenali'),
          ),
        );
      }
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text(
            'Login gagal.\n'
            'Karyawan: alma@email.com / password123\n'
            'Admin: admin@gmail.com / admin123',
          ),
          duration: Duration(seconds: 4),
        ),
      );
    }
  }

  /// 🎯 DEMO LOGIN
  void _fillDemoCredentials(String role) {
    if (role == 'Admin') {
      _emailController.text = 'admin@gmail.com';
      _passwordController.text = 'admin123';

      setState(() {
        _selectedRole = 'Admin';
      });
    } else {
      _emailController.text = 'alma@email.com';
      _passwordController.text = 'password123';

      setState(() {
        _selectedRole = 'Karyawan';
      });
    }
  }

  /// ❓ FORGOT PASSWORD
  void _showForgotPasswordHelp() {
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: const Text('Demo Account'),
          content: const Text(
            'Karyawan:\n'
            'alma@email.com\n'
            'password123\n\n'
            'Admin:\n'
            'admin@gmail.com\n'
            'admin123',
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('Tutup'),
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final authProvider = context.watch<AuthProvider>();

    const primaryColor = Color(0xFF6D40D4);

    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              Color(0xFF7D56F0),
              Color(0xFF4E2DD2),
            ],
          ),
        ),
        child: SafeArea(
          bottom: false,
          child: SingleChildScrollView(
            padding: const EdgeInsets.symmetric(
              horizontal: 24,
              vertical: 24,
            ),
            child: Column(
              children: [
                const SizedBox(height: 16),

                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(28),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(32),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.12),
                        blurRadius: 18,
                        offset: const Offset(0, 10),
                      ),
                    ],
                  ),

                  /// ✅ FORM FIX
                  child: Form(
                    key: _formKey,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [

                        /// 🏢 LOGO
                        Center(
                          child: Container(
                            width: 120,
                            height: 120,
                            decoration: BoxDecoration(
                              color: primaryColor.withOpacity(0.1),
                              shape: BoxShape.circle,
                            ),
                            child: Center(
                              child: ClipOval(
                                child: Image.asset(
                                  'assets/images/logo.png',
                                  width: 84,
                                  height: 84,
                                  fit: BoxFit.contain,
                                  errorBuilder:
                                      (context, error, stackTrace) {
                                    return const Icon(
                                      Icons.business,
                                      size: 60,
                                      color: primaryColor,
                                    );
                                  },
                                ),
                              ),
                            ),
                          ),
                        ),

                        const SizedBox(height: 20),

                        /// 👋 TITLE
                        const Text(
                          'Halo!',
                          style: TextStyle(
                            fontSize: 36,
                            fontWeight: FontWeight.bold,
                          ),
                        ),

                        const SizedBox(height: 8),

                        const Text(
                          'Ready to start your day?',
                          style: TextStyle(
                            fontSize: 16,
                            color: Colors.black54,
                          ),
                        ),

                        const SizedBox(height: 28),

                        /// 📧 EMAIL
                        const Text(
                          'Email',
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                          ),
                        ),

                        const SizedBox(height: 8),

                        TextFormField(
                          controller: _emailController,
                          keyboardType: TextInputType.emailAddress,
                          validator: (value) {
                            if (value == null || value.isEmpty) {
                              return 'Email tidak boleh kosong';
                            }

                            if (!value.contains('@')) {
                              return 'Email tidak valid';
                            }

                            return null;
                          },
                          decoration: InputDecoration(
                            hintText: 'your.email@gmail.com',
                            filled: true,
                            fillColor: const Color(0xFFF5F2FF),
                            prefixIcon: const Icon(
                              Icons.email_outlined,
                              color: primaryColor,
                            ),
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(18),
                              borderSide: BorderSide.none,
                            ),
                          ),
                        ),

                        const SizedBox(height: 20),

                        /// 🔒 PASSWORD
                        const Text(
                          'Password',
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                          ),
                        ),

                        const SizedBox(height: 8),

                        TextFormField(
                          controller: _passwordController,
                          obscureText: true,
                          validator: (value) {
                            if (value == null || value.isEmpty) {
                              return 'Password tidak boleh kosong';
                            }

                            if (value.length < 6) {
                              return 'Password minimal 6 karakter';
                            }

                            return null;
                          },
                          decoration: InputDecoration(
                            hintText: 'Enter your password',
                            filled: true,
                            fillColor: const Color(0xFFF5F2FF),
                            prefixIcon: const Icon(
                              Icons.lock_outline,
                              color: primaryColor,
                            ),
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(18),
                              borderSide: BorderSide.none,
                            ),
                          ),
                        ),

                        const SizedBox(height: 18),

                        /// 👥 ROLE
                        const Text(
                          'Login sebagai',
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                          ),
                        ),

                        const SizedBox(height: 8),

                        Row(
                          children: [
                            Expanded(
                              child: ElevatedButton(
                                style: ElevatedButton.styleFrom(
                                  backgroundColor:
                                      _selectedRole == 'Karyawan'
                                          ? primaryColor
                                          : const Color(0xFFEDE6FF),

                                  foregroundColor:
                                      _selectedRole == 'Karyawan'
                                          ? Colors.white
                                          : primaryColor,

                                  elevation: 0,

                                  shape: RoundedRectangleBorder(
                                    borderRadius:
                                        BorderRadius.circular(16),
                                  ),
                                ),
                                onPressed: () {
                                  setState(() {
                                    _selectedRole = 'Karyawan';
                                  });
                                },
                                child: const Text('Karyawan'),
                              ),
                            ),

                            const SizedBox(width: 12),

                            Expanded(
                              child: ElevatedButton(
                                style: ElevatedButton.styleFrom(
                                  backgroundColor:
                                      _selectedRole == 'Admin'
                                          ? primaryColor
                                          : const Color(0xFFEDE6FF),

                                  foregroundColor:
                                      _selectedRole == 'Admin'
                                          ? Colors.white
                                          : primaryColor,

                                  elevation: 0,

                                  shape: RoundedRectangleBorder(
                                    borderRadius:
                                        BorderRadius.circular(16),
                                  ),
                                ),
                                onPressed: () {
                                  setState(() {
                                    _selectedRole = 'Admin';
                                  });
                                },
                                child: const Text('Admin'),
                              ),
                            ),
                          ],
                        ),

                        const SizedBox(height: 28),

                        /// 🚀 LOGIN BUTTON
                        SizedBox(
                          width: double.infinity,
                          height: 56,
                          child: ElevatedButton(
                            style: ElevatedButton.styleFrom(
                              backgroundColor: primaryColor,
                              shape: RoundedRectangleBorder(
                                borderRadius:
                                    BorderRadius.circular(16),
                              ),
                            ),
                            onPressed:
                                authProvider.isLoading
                                    ? null
                                    : _handleLogin,
                            child:
                                authProvider.isLoading
                                    ? const CircularProgressIndicator(
                                        color: Colors.white,
                                      )
                                    : const Text(
                                        'Login',
                                        style: TextStyle(
                                          fontSize: 18,
                                          fontWeight: FontWeight.bold,
                                        ),
                                      ),
                          ),
                        ),

                        const SizedBox(height: 12),

                        /// ❓ REMEMBER & FORGOT
                        Row(
                          mainAxisAlignment:
                              MainAxisAlignment.spaceBetween,
                          children: [
                            const Text(
                              'Remember Me',
                              style: TextStyle(
                                color: Colors.black54,
                              ),
                            ),
                            TextButton(
                              onPressed: _showForgotPasswordHelp,
                              child: const Text(
                                'Forgot password?',
                                style: TextStyle(
                                  color: primaryColor,
                                ),
                              ),
                            ),
                          ],
                        ),

                        const SizedBox(height: 16),

                        /// 🎯 DEMO BUTTON
                        Row(
                          children: [
                            Expanded(
                              child: OutlinedButton(
                                onPressed: () =>
                                    _fillDemoCredentials(
                                      'Karyawan',
                                    ),
                                style: OutlinedButton.styleFrom(
                                  side: BorderSide(
                                    color: primaryColor.withOpacity(0.4),
                                  ),
                                  minimumSize:
                                      const Size(double.infinity, 48),
                                  shape: RoundedRectangleBorder(
                                    borderRadius:
                                        BorderRadius.circular(16),
                                  ),
                                ),
                                child: const Text('Demo Karyawan'),
                              ),
                            ),

                            const SizedBox(width: 12),

                            Expanded(
                              child: OutlinedButton(
                                onPressed: () =>
                                    _fillDemoCredentials('Admin'),
                                style: OutlinedButton.styleFrom(
                                  side: BorderSide(
                                    color: primaryColor.withOpacity(0.4),
                                  ),
                                  minimumSize:
                                      const Size(double.infinity, 48),
                                  shape: RoundedRectangleBorder(
                                    borderRadius:
                                        BorderRadius.circular(16),
                                  ),
                                ),
                                child: const Text('Demo Admin'),
                              ),
                            ),
                          ],
                        ),

                        const SizedBox(height: 20),

                        /// 📝 FOOTER
                        const Center(
                          child: Text(
                            'Don\'t have an account? Sign Up',
                            style: TextStyle(color: Colors.grey),
                          ),
                        ),

                        const SizedBox(height: 8),
                      ],
                    ),
                  ),
                ),

                const SizedBox(height: 24),
              ],
            ),
          ),
        ),
      ),
    );
  }
}