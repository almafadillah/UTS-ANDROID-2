import 'package:flutter/material.dart';
import 'form_pengajuan.dart';

class _PengajuanOption {
  final String jenis;
  final String title;
  final String subtitle;
  final IconData icon;

  const _PengajuanOption({
    required this.jenis,
    required this.title,
    required this.subtitle,
    required this.icon,
  });
}

const _pengajuanOptions = [
  _PengajuanOption(
    jenis: 'Kasbon',
    title: 'Kasbon',
    subtitle: 'Ajukan pinjaman dana sebelum gajian.',
    icon: Icons.wallet,
  ),
  _PengajuanOption(
    jenis: 'Cuti',
    title: 'Cuti',
    subtitle: 'Ajukan cuti tahunan atau cuti khusus.',
    icon: Icons.calendar_month,
  ),
  _PengajuanOption(
    jenis: 'Izin',
    title: 'Izin',
    subtitle: 'Ajukan izin tidak masuk kerja karena keperluan tertentu.',
    icon: Icons.assignment_turned_in,
  ),
];

class PengajuanScreen extends StatelessWidget {
  const PengajuanScreen({super.key});

  // Definisi palet warna HRFlow
  final Color primaryPurple = const Color(0xFF520085); // Ungu Tua (Logo/Tombol)
  final Color lightPurple = const Color(0xFF9E8DED);   // Ungu Muda (Background)

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: lightPurple, // Latar belakang mengikuti desain
      appBar: AppBar(
        backgroundColor: Colors.white,
        foregroundColor: primaryPurple,
        elevation: 0,
        centerTitle: true,
        shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(bottom: Radius.circular(20)),
        ),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new, size: 20),
          onPressed: () => Navigator.of(context).pop(),
        ),
        title: const Text(
          'Menu Pengajuan',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Pilih jenis pengajuan',
              style: TextStyle(
                fontSize: 22, 
                fontWeight: FontWeight.bold, 
                color: Colors.white
              ),
            ),
            const Text(
              'Silahkan pilih kategori di bawah ini',
              style: TextStyle(fontSize: 14, color: Colors.white70),
            ),
            const SizedBox(height: 24),
            Expanded(
              child: ListView.separated(
                itemCount: _pengajuanOptions.length,
                separatorBuilder: (context, index) => const SizedBox(height: 16),
                itemBuilder: (context, index) {
                  final option = _pengajuanOptions[index];
                  return _PengajuanTypeCard(
                    option: option,
                    primaryColor: primaryPurple,
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => FormPengajuan(initialJenis: option.jenis),
                        ),
                      );
                    },
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _PengajuanTypeCard extends StatelessWidget {
  final _PengajuanOption option;
  final VoidCallback onTap;
  final Color primaryColor;

  const _PengajuanTypeCard({
    required this.option,
    required this.onTap,
    required this.primaryColor,
  });

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.white, // Kartu berwarna putih agar kontras dengan latar ungu
      borderRadius: BorderRadius.circular(20),
      elevation: 4,
      shadowColor: Colors.black26,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(20),
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Row(
            children: [
              Container(
                width: 56,
                height: 56,
                decoration: BoxDecoration(
                  color: primaryColor.withOpacity(0.1), // Background ikon ungu transparan
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Icon(option.icon, size: 28, color: primaryColor),
              ),
              const SizedBox(width: 18),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      option.title,
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: primaryColor, // Judul mengikuti warna tema
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      option.subtitle,
                      style: const TextStyle(fontSize: 13, color: Colors.black54),
                    ),
                  ],
                ),
              ),
              Icon(Icons.chevron_right, color: primaryColor),
            ],
          ),
        ),
      ),
    );
  }
}