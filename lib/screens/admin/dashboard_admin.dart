import 'package:flutter/material.dart';
import 'data_karyawan.dart';
import 'persetujuan_screen.dart';
import 'surat_peringatan_screen.dart';
import 'admin_profile_screen.dart';

class DashboardAdmin extends StatefulWidget {
  const DashboardAdmin({super.key});

  @override
  State<DashboardAdmin> createState() => _DashboardAdminState();
}

class _DashboardAdminState extends State<DashboardAdmin> {
  int _selectedIndex = 0;

  // Tema Warna HRFlow yang lebih Modern
  final Color primaryPurple = const Color(0xFF7D56F0);
  final Color backgroundLight = const Color(0xFFF8F7FF);

  late List<Widget> _screens;

  @override
  void initState() {
    super.initState();
    _screens = [
      const _HomeScreen(),
      const PersetujuanScreen(),
      const DataKaryawan(),
      const SuratPeringatanScreen(),
      const AdminProfileScreen(),
    ];
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: backgroundLight,
      body: _screens[_selectedIndex],
      // Bottom Navigation yang lebih bersih
      bottomNavigationBar: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: const BorderRadius.vertical(top: Radius.circular(25)),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.04),
              blurRadius: 20,
              offset: const Offset(0, -5),
            )
          ],
        ),
        child: ClipRRect(
          borderRadius: const BorderRadius.vertical(top: Radius.circular(25)),
          child: BottomNavigationBar(
            currentIndex: _selectedIndex,
            type: BottomNavigationBarType.fixed,
            selectedItemColor: primaryPurple,
            unselectedItemColor: Colors.grey.shade400,
            selectedLabelStyle: const TextStyle(fontWeight: FontWeight.bold, fontSize: 12),
            unselectedLabelStyle: const TextStyle(fontSize: 11),
            elevation: 0,
            backgroundColor: Colors.white,
            onTap: (index) => setState(() => _selectedIndex = index),
            items: const [
              BottomNavigationBarItem(icon: Icon(Icons.grid_view_rounded), label: 'Beranda'),
              BottomNavigationBarItem(icon: Icon(Icons.task_alt_rounded), label: 'Approval'),
              BottomNavigationBarItem(icon: Icon(Icons.people_alt_rounded), label: 'Karyawan'),
              BottomNavigationBarItem(icon: Icon(Icons.warning_amber_rounded), label: 'SP'),
              BottomNavigationBarItem(icon: Icon(Icons.account_circle_rounded), label: 'Profil'),
            ],
          ),
        ),
      ),
    );
  }
}

class _HomeScreen extends StatelessWidget {
  const _HomeScreen();

  final Color primaryPurple = const Color(0xFF7D56F0);
  
  // Data absensi dalam persen (%) agar jelas maknanya
  final List<Map<String, dynamic>> attendanceData = const [
    {'day': 'Sen', 'value': 85},
    {'day': 'Sel', 'value': 92},
    {'day': 'Rab', 'value': 78},
    {'day': 'Kam', 'value': 95},
    {'day': 'Jum', 'value': 88},
    {'day': 'Sab', 'value': 40},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8F7FF),
      appBar: AppBar(
        backgroundColor: primaryPurple,
        elevation: 0,
        automaticallyImplyLeading: false,
        toolbarHeight: 100,
        shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(bottom: Radius.circular(35)),
        ),
        title: const Padding(
          padding: EdgeInsets.symmetric(horizontal: 10),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('Hello, Admin', style: TextStyle(color: Colors.white70, fontSize: 14)),
              Text(
                'HRFlow Dashboard',
                style: TextStyle(color: Colors.white, fontSize: 24, fontWeight: FontWeight.bold),
              ),
            ],
          ),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildStatGrid(),
            const SizedBox(height: 24),
            _buildChartCard(),
            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }

  Widget _buildStatGrid() {
    return GridView.count(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      crossAxisCount: 2,
      crossAxisSpacing: 15,
      mainAxisSpacing: 15,
      childAspectRatio: 1.3,
      children: [
        _buildInfoCard('Total Staff', '155', Icons.people_outline, Colors.blue),
        _buildInfoCard('Hadir', '130', Icons.check_circle_outline, Colors.green),
        _buildInfoCard('Pending', '15', Icons.hourglass_empty_rounded, Colors.orange),
        _buildInfoCard('Izin/Sakit', '10', Icons.front_hand_outlined, Colors.red),
      ],
    );
  }

  Widget _buildInfoCard(String label, String value, IconData icon, Color accentColor) {
    return Container(
      padding: const EdgeInsets.all(15),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(color: Colors.black.withOpacity(0.02), blurRadius: 10, offset: const Offset(0, 5))
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(color: accentColor.withOpacity(0.1), borderRadius: BorderRadius.circular(10)),
            child: Icon(icon, color: accentColor, size: 20),
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(value, style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
              Text(label, style: const TextStyle(fontSize: 12, color: Colors.black45)),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildChartCard() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(25),
        boxShadow: [
          BoxShadow(color: Colors.black.withOpacity(0.02), blurRadius: 10, offset: const Offset(0, 5))
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Tingkat Kehadiran (%)',
            style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
          ),
          const Text('Rata-rata kehadiran minggu ini', style: TextStyle(color: Colors.black45, fontSize: 12)),
          const SizedBox(height: 30),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            crossAxisAlignment: CrossAxisAlignment.end,
            children: attendanceData.map((data) {
              return Column(
                children: [
                  Text('${data['value']}%', style: TextStyle(fontSize: 10, color: primaryPurple, fontWeight: FontWeight.bold)),
                  const SizedBox(height: 8),
                  Container(
                    width: 30,
                    height: (data['value'] as int).toDouble(),
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                        colors: [primaryPurple, primaryPurple.withOpacity(0.3)],
                      ),
                      borderRadius: BorderRadius.circular(6),
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(data['day'], style: const TextStyle(fontSize: 11, color: Colors.black38)),
                ],
              );
            }).toList(),
          ),
        ],
      ),
    );
  }
}