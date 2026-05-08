import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../providers/auth_provider.dart';
import '../../widgets/card_menu.dart';
import 'pengajuan_screen.dart';
import 'absensi_screen.dart';
import 'notifikasi_screen.dart';
import 'karyawan_profile_screen.dart';

class DashboardKaryawan extends StatefulWidget {
  const DashboardKaryawan({super.key});

  @override
  State<DashboardKaryawan> createState() => _DashboardKaryawanState();
}

class _DashboardKaryawanState extends State<DashboardKaryawan> {
  int _selectedIndex = 0;

  void _showComingSoon(BuildContext context, String title) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('$title belum tersedia.'),
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
      ),
    );
  }

  void _onItemTapped(int index) {
    setState(() => _selectedIndex = index);
    // Navigasi berdasarkan index
    final screens = [
      null, // Beranda
      const PengajuanScreen(),
      const AbsensiScreen(),
      const NotifikasiScreen(),
      const KaryawanProfileScreen(),
    ];

    if (screens[index] != null) {
      Navigator.push(
        context,
        MaterialPageRoute(builder: (_) => screens[index]!),
      ).then((_) => setState(() => _selectedIndex = 0)); // Reset ke home setelah kembali
    }
  }

  @override
  Widget build(BuildContext context) {
    final authProvider = context.watch<AuthProvider>();
    final user = authProvider.currentUser;

    const primaryColor = Color(0xFF6C63FF); // Modern Indigo
    const accentColor = Color(0xFFF8F9FE); // Light Greyish White

    return Scaffold(
      backgroundColor: accentColor,
      body: CustomScrollView(
        slivers: [
          // --- MODERN SLIVER APPBAR ---
          SliverAppBar(
            expandedHeight: 180,
            floating: false,
            pinned: true,
            elevation: 0,
            backgroundColor: primaryColor,
            flexibleSpace: FlexibleSpaceBar(
              background: Container(
                decoration: const BoxDecoration(
                  gradient: LinearGradient(
                    colors: [Color(0xFF6C63FF), Color(0xFF8B5CF6)],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                ),
                child: Stack(
                  children: [
                    // Dekorasi Lingkaran
                    Positioned(
                      top: -20,
                      right: -20,
                      child: CircleAvatar(radius: 60, backgroundColor: Colors.white.withOpacity(0.1)),
                    ),
                    Padding(
                      padding: const EdgeInsets.only(left: 20, bottom: 40),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.end,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Hi, ${user?.name ?? 'User'}!',
                            style: const TextStyle(
                              color: Colors.white,
                              fontSize: 26,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          const Text(
                            'Selamat datang kembali di HRFlow',
                            style: TextStyle(color: Colors.white70, fontSize: 14),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
            actions: [
              IconButton(
                icon: const Icon(Icons.notifications_none_rounded, color: Colors.white),
                onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const NotifikasiScreen())),
              ),
              const SizedBox(width: 8),
              Padding(
                padding: const EdgeInsets.only(right: 16),
                child: GestureDetector(
                  onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const KaryawanProfileScreen())),
                  child: CircleAvatar(
                    radius: 18,
                    backgroundColor: Colors.white24,
                    child: Text((user?.name ?? 'A')[0], style: const TextStyle(color: Colors.white)),
                  ),
                ),
              ),
            ],
          ),

          // --- CONTENT SECTION ---
          SliverToBoxAdapter(
            child: Transform.translate(
              offset: const Offset(0, -5),
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Status Card
                    _buildAttendanceStatus(),
                    const SizedBox(height: 25),
                    
                    const Text(
                      'Aksi Cepat',
                      style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Color(0xFF2D3142)),
                    ),
                    const SizedBox(height: 16),
                    
                    // Grid Menu
                    _buildGridMenu(context),
                    const SizedBox(height: 25),

                    // Info Section
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        const Text(
                          'Informasi Terbaru',
                          style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Color(0xFF2D3142)),
                        ),
                        TextButton(
                          onPressed: () {},
                          child: const Text('Lihat Semua', style: TextStyle(color: primaryColor)),
                        ),
                      ],
                    ),
                    _buildInfoCard(),
                    const SizedBox(height: 100),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
      bottomNavigationBar: _buildBottomNav(),
    );
  }

  Widget _buildAttendanceStatus() {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(24),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 20,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: const Color(0xFFEEF2FF),
              borderRadius: BorderRadius.circular(16),
            ),
            child: const Icon(Icons.timer_outlined, color: Color(0xFF6C63FF), size: 30),
          ),
          const SizedBox(width: 16),
          const Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('Status Absen Hari Ini', style: TextStyle(color: Colors.black54, fontSize: 13)),
              SizedBox(height: 4),
              Text('Belum Ada Absen', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 17)),
            ],
          ),
          const Spacer(),
          const Icon(Icons.chevron_right, color: Colors.grey),
        ],
      ),
    );
  }

  Widget _buildGridMenu(BuildContext context) {
    return GridView.count(
      crossAxisCount: 3,
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      mainAxisSpacing: 16,
      crossAxisSpacing: 16,
      children: [
        _menuItem(context, Icons.fingerprint_rounded, 'Absensi', const Color(0xFF6C63FF), const AbsensiScreen()),
        _menuItem(context, Icons.assignment_outlined, 'Pengajuan', const Color(0xFFFF9F43), const PengajuanScreen()),
        _menuItem(context, Icons.person_search_outlined, 'Profil', const Color(0xFF4B7BEC), const KaryawanProfileScreen()),
        _menuItem(context, Icons.account_balance_wallet_outlined, 'Kasbon', const Color(0xFF20BF6B), null, title: 'Kasbon'),
        _menuItem(context, Icons.event_available_outlined, 'Cuti', const Color(0xFFEB3B5A), null, title: 'Cuti'),
        _menuItem(context, Icons.description_outlined, 'Izin', const Color(0xFF8854D0), null, title: 'Izin'),
      ],
    );
  }

  Widget _menuItem(BuildContext context, IconData icon, String label, Color color, Widget? target, {String? title}) {
    return GestureDetector(
      onTap: () {
        if (target != null) {
          Navigator.push(context, MaterialPageRoute(builder: (_) => target));
        } else {
          _showComingSoon(context, title ?? label);
        }
      },
      child: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: Colors.grey.withOpacity(0.1)),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, color: color, size: 32),
            const SizedBox(height: 8),
            Text(label, style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w600, color: Color(0xFF2D3142))),
          ],
        ),
      ),
    );
  }

  Widget _buildInfoCard() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: Colors.red.withOpacity(0.1)),
      ),
      child: Row(
        children: [
          const CircleAvatar(
            backgroundColor: Color(0xFFFFE5E5),
            child: Icon(Icons.warning_amber_rounded, color: Colors.red),
          ),
          const SizedBox(width: 16),
          const Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Peringatan Kedisiplinan', style: TextStyle(fontWeight: FontWeight.bold)),
                Text('Terlambat 3x berturut-turut', style: TextStyle(fontSize: 12, color: Colors.black54)),
              ],
            ),
          ),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
            decoration: BoxDecoration(color: Colors.red, borderRadius: BorderRadius.circular(8)),
            child: const Text('SP 1', style: TextStyle(color: Colors.white, fontSize: 10, fontWeight: FontWeight.bold)),
          ),
        ],
      ),
    );
  }

  Widget _buildBottomNav() {
    return Container(
      decoration: BoxDecoration(
        boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 20)],
      ),
      child: BottomNavigationBar(
        currentIndex: _selectedIndex,
        onTap: _onItemTapped,
        type: BottomNavigationBarType.fixed,
        backgroundColor: Colors.white,
        selectedItemColor: const Color(0xFF6C63FF),
        unselectedItemColor: Colors.grey,
        showSelectedLabels: true,
        showUnselectedLabels: true,
        selectedLabelStyle: const TextStyle(fontSize: 12, fontWeight: FontWeight.bold),
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.grid_view_rounded), label: 'Beranda'),
          BottomNavigationBarItem(icon: Icon(Icons.assignment_rounded), label: 'Pengajuan'),
          BottomNavigationBarItem(icon: Icon(Icons.add_circle_rounded, size: 40, color: Color(0xFF6C63FF)), label: ''),
          BottomNavigationBarItem(icon: Icon(Icons.chat_bubble_outline_rounded), label: 'Info'),
          BottomNavigationBarItem(icon: Icon(Icons.person_outline_rounded), label: 'Profil'),
        ],
      ),
    );
  }
}