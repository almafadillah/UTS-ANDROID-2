import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../providers/auth_provider.dart';

class AdminProfileScreen extends StatefulWidget {
  const AdminProfileScreen({super.key});

  @override
  State<AdminProfileScreen> createState() => _AdminProfileScreenState();
}

class _AdminProfileScreenState extends State<AdminProfileScreen> {
  // Warna Tema HRFlow
  final Color primaryPurple = const Color(0xFF520085);
  final Color lightPurple = const Color(0xFF9E8DED);

  @override
  Widget build(BuildContext context) {
    final authProvider = context.watch<AuthProvider>();
    final user = authProvider.currentUser;

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        centerTitle: true,
        title: Text('Profil Admin', 
          style: TextStyle(color: primaryPurple, fontWeight: FontWeight.bold)),
        leading: IconButton(
          icon: Icon(Icons.arrow_back, color: primaryPurple),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
        child: Column(
          children: [
            // Header Profil
            Center(
              child: Stack(
                children: [
                  Container(
                    padding: const EdgeInsets.all(4),
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      border: Border.all(color: lightPurple, width: 2),
                    ),
                    child: CircleAvatar(
                      radius: 55,
                      backgroundColor: primaryPurple,
                      child: Text(
                        (user?.name ?? 'A')[0].toUpperCase(),
                        style: const TextStyle(color: Colors.white, fontSize: 45, fontWeight: FontWeight.bold),
                      ),
                    ),
                  ),
                  Positioned(
                    bottom: 0,
                    right: 4,
                    child: CircleAvatar(
                      radius: 18,
                      backgroundColor: lightPurple,
                      child: const Icon(Icons.verified_user, color: Colors.white, size: 18),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16),
            Text(
              user?.name ?? 'Admin HR',
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: primaryPurple),
            ),
            Text(
              user?.role ?? 'Super Admin',
              style: TextStyle(fontSize: 14, color: lightPurple, fontWeight: FontWeight.w500),
            ),
            const SizedBox(height: 32),

            // Info Card
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: Colors.grey[50],
                borderRadius: BorderRadius.circular(24),
                border: Border.all(color: Colors.grey[200]!),
              ),
              child: Column(
                children: [
                  _buildContactRow(Icons.email_rounded, 'Email', 'helenatmisuri@gmail.com'),
                  _buildDivider(),
                  _buildContactRow(Icons.phone_iphone_rounded, 'No. HP', '0838 - 8795 - 2523'),
                  _buildDivider(),
                  _buildContactRow(Icons.location_on_rounded, 'Alamat Kantor', 'Cilegon, Banten'),
                  _buildDivider(),
                  _buildContactRow(Icons.calendar_month_rounded, 'Bergabung', '1 Jan 2020'),
                ],
              ),
            ),
            const SizedBox(height: 32),

            _buildActionButton(
              icon: Icons.edit_rounded,
              label: 'Edit Profil',
              onPressed: () => _showEditProfileSheet(context, user),
            ),
            const SizedBox(height: 12),
            _buildActionButton(
              icon: Icons.lock_reset_rounded,
              label: 'Ubah Password',
              onPressed: () => _showChangePasswordSheet(context),
            ),
            const SizedBox(height: 24),
            
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.redAccent[700],
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                  elevation: 0,
                ),
                onPressed: () async {
                  await authProvider.logout();
                  if (!context.mounted) return;
                  Navigator.of(context).pushNamedAndRemoveUntil('/', (route) => false);
                },
                child: const Text('Keluar Aplikasi', style: TextStyle(fontWeight: FontWeight.bold)),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildContactRow(IconData icon, String label, String value) {
    return Row(
      children: [
        Icon(icon, color: lightPurple, size: 22),
        const SizedBox(width: 16),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(label, style: const TextStyle(fontSize: 11, color: Colors.grey)),
            Text(value, style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w600)),
          ],
        ),
      ],
    );
  }

  Widget _buildDivider() => Divider(height: 24, color: Colors.grey[200]);

  Widget _buildActionButton({required IconData icon, required String label, required VoidCallback onPressed}) {
    return SizedBox(
      width: double.infinity,
      child: OutlinedButton.icon(
        icon: Icon(icon, size: 20),
        label: Text(label),
        style: OutlinedButton.styleFrom(
          foregroundColor: primaryPurple,
          side: BorderSide(color: lightPurple.withOpacity(0.5)),
          padding: const EdgeInsets.symmetric(vertical: 15),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        ),
        onPressed: onPressed,
      ),
    );
  }

  void _showEditProfileSheet(BuildContext context, dynamic user) {
    final nameController = TextEditingController(text: user?.name ?? '');
    final emailController = TextEditingController(text: 'helenatmisuri@gmail.com');
    final phoneController = TextEditingController(text: '0838 - 8795 - 2523');
    final addressController = TextEditingController(text: 'Cilegon, Banten');
    final joinDateController = TextEditingController(text: '1 Jan 2020');

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) => Container(
        decoration: const BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.vertical(top: Radius.circular(25)),
        ),
        padding: EdgeInsets.only(
          bottom: MediaQuery.of(context).viewInsets.bottom,
          left: 24, right: 24, top: 24,
        ),
        child: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('Edit Profil Admin', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: primaryPurple)),
              const SizedBox(height: 20),
              _buildEditField('Nama Lengkap', nameController, Icons.person_outline),
              _buildEditField('Email', emailController, Icons.email_outlined),
              _buildEditField('No. HP', phoneController, Icons.phone_android_outlined),
              _buildEditField('Alamat Kantor', addressController, Icons.location_on_outlined),
              _buildEditField('Tanggal Bergabung', joinDateController, Icons.calendar_today_outlined, isReadOnly: true),
              const SizedBox(height: 24),
              ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: primaryPurple,
                  minimumSize: const Size(double.infinity, 55),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                ),
                onPressed: () {
                  Navigator.pop(context);
                  ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Profil diperbarui')));
                },
                child: const Text('Simpan Perubahan', style: TextStyle(color: Colors.white)),
              ),
              const SizedBox(height: 24),
            ],
          ),
        ),
      ),
    );
  }

  void _showChangePasswordSheet(BuildContext context) {
    final oldPasswordController = TextEditingController();
    final newPasswordController = TextEditingController();

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) => Container(
        decoration: const BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.vertical(top: Radius.circular(25)),
        ),
        padding: EdgeInsets.only(
          bottom: MediaQuery.of(context).viewInsets.bottom,
          left: 24, right: 24, top: 24,
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text('Ganti Password', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: primaryPurple)),
            const SizedBox(height: 20),
            // Perbaikan ikon di sini: Icons.lock_outline dan Icons.lock_reset
            _buildEditField('Password Lama', oldPasswordController, Icons.lock_outline, isPassword: true),
            _buildEditField('Password Baru', newPasswordController, Icons.lock_reset, isPassword: true),
            const SizedBox(height: 24),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: primaryPurple,
                minimumSize: const Size(double.infinity, 55),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
              ),
              onPressed: () {
                Navigator.pop(context);
                ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Password berhasil diubah')));
              },
              child: const Text('Perbarui Password', style: TextStyle(color: Colors.white)),
            ),
            const SizedBox(height: 24),
          ],
        ),
      ),
    );
  }

  // Fungsi helper yang sudah diperbaiki parameternya
  Widget _buildEditField(String label, TextEditingController controller, IconData icon, {bool isReadOnly = false, bool isPassword = false}) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: TextField(
        controller: controller,
        readOnly: isReadOnly,
        obscureText: isPassword,
        decoration: InputDecoration(
          labelText: label,
          prefixIcon: Icon(icon, color: lightPurple),
          filled: true,
          fillColor: Colors.grey[50],
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12), 
            borderSide: BorderSide(color: Colors.grey[200]!)
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12), 
            borderSide: BorderSide(color: lightPurple)
          ),
        ),
      ),
    );
  }
}