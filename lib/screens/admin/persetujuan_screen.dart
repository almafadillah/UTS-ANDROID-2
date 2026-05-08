import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../providers/pengajuan_provider.dart';

class PersetujuanScreen extends StatefulWidget {
  const PersetujuanScreen({super.key});

  @override
  State<PersetujuanScreen> createState() => _PersetujuanScreenState();
}

class _PersetujuanScreenState extends State<PersetujuanScreen> {
  String _selectedFilter = 'Semua';

  // Warna Tema HRFlow
  final Color primaryPurple = const Color(0xFF520085); // Ungu Tua
  final Color lightPurple = const Color(0xFF9E8DED);   // Ungu Muda

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: lightPurple, // Latar belakang ungu muda
      appBar: AppBar(
        backgroundColor: Colors.white,
        foregroundColor: primaryPurple,
        elevation: 0,
        centerTitle: true,
        title: const Text(
          'Persetujuan Pengajuan',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(bottom: Radius.circular(20)),
        ),
      ),
      body: Column(
        children: [
          // Filter tabs
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 20, horizontal: 16),
            child: SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(
                children: [
                  _buildFilterTab('Semua'),
                  const SizedBox(width: 10),
                  _buildFilterTab('Izin/Cuti'),
                  const SizedBox(width: 10),
                  _buildFilterTab('Kasbon'),
                ],
              ),
            ),
          ),
          
          // Pengajuan list
          Expanded(
            child: Container(
              decoration: const BoxDecoration(
                color: Colors.transparent,
              ),
              child: Consumer<PengajuanProvider>(
                builder: (context, provider, _) {
                  final filteredPengajuan = _filterPengajuan(provider);

                  if (filteredPengajuan.isEmpty) {
                    return Center(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(Icons.assignment_turned_in_outlined, size: 80, color: Colors.white.withOpacity(0.5)),
                          const SizedBox(height: 16),
                          const Text(
                            'Tidak ada pengajuan pending',
                            style: TextStyle(color: Colors.white, fontSize: 16),
                          ),
                        ],
                      ),
                    );
                  }

                  return ListView.builder(
                    padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                    itemCount: filteredPengajuan.length,
                    itemBuilder: (context, index) {
                      final pengajuan = filteredPengajuan[index];
                      final actualIndex = provider.listPengajuan.indexOf(pengajuan);
                      return _buildPengajuanCard(context, provider, pengajuan, actualIndex);
                    },
                  );
                },
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildFilterTab(String label) {
    final isSelected = _selectedFilter == label;
    return GestureDetector(
      onTap: () => setState(() => _selectedFilter = label),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 300),
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 10),
        decoration: BoxDecoration(
          color: isSelected ? primaryPurple : Colors.white.withOpacity(0.3),
          borderRadius: BorderRadius.circular(15),
          border: Border.all(
            color: isSelected ? Colors.transparent : Colors.white,
            width: 1,
          ),
        ),
        child: Text(
          label,
          style: TextStyle(
            color: Colors.white,
            fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
          ),
        ),
      ),
    );
  }

  Widget _buildPengajuanCard(BuildContext context, PengajuanProvider provider, dynamic pengajuan, int actualIndex) {
    final name = pengajuan.keterangan?.split(' ').take(2).join(' ') ?? 'Pengajuan';
    final jenis = pengajuan.jenis ?? '';
    final date = pengajuan.tanggal != null
        ? '${pengajuan.tanggal.day.toString().padLeft(2, '0')} ${_getMonthName(pengajuan.tanggal.month)}'
        : '';
    final nominal = pengajuan.nominal ?? 0;

    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            Row(
              children: [
                CircleAvatar(
                  radius: 26,
                  backgroundColor: lightPurple.withOpacity(0.2),
                  child: Text(
                    name.isNotEmpty ? name[0].toUpperCase() : 'P',
                    style: TextStyle(color: primaryPurple, fontWeight: FontWeight.bold, fontSize: 18),
                  ),
                ),
                const SizedBox(width: 14),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        name,
                        style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16, color: primaryPurple),
                      ),
                      const SizedBox(height: 4),
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                        decoration: BoxDecoration(
                          color: Colors.grey[100],
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: Text(
                          jenis,
                          style: TextStyle(color: primaryPurple, fontSize: 11, fontWeight: FontWeight.w600),
                        ),
                      ),
                    ],
                  ),
                ),
                Text(
                  jenis == 'Kasbon' ? 'Rp${nominal.toStringAsFixed(0)}' : date,
                  style: const TextStyle(fontWeight: FontWeight.bold, color: Colors.black54),
                ),
              ],
            ),
            const Divider(height: 24),
            Row(
              children: [
                Expanded(
                  child: OutlinedButton(
                    onPressed: () => provider.reject(actualIndex),
                    style: OutlinedButton.styleFrom(
                      side: BorderSide(color: Colors.red.shade300),
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                      foregroundColor: Colors.red,
                    ),
                    child: const Text('Tolak'),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: ElevatedButton(
                    onPressed: () => provider.approve(actualIndex),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: primaryPurple,
                      foregroundColor: Colors.white,
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                      elevation: 0,
                    ),
                    child: const Text('Setujui'),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  List<dynamic> _filterPengajuan(PengajuanProvider provider) {
    if (_selectedFilter == 'Semua') {
      return provider.listPengajuan;
    } else if (_selectedFilter == 'Izin/Cuti') {
      return provider.listPengajuan.where((p) => p.jenis == 'Izin' || p.jenis == 'Cuti').toList();
    } else if (_selectedFilter == 'Kasbon') {
      return provider.listPengajuan.where((p) => p.jenis == 'Kasbon').toList();
    }
    return [];
  }

  String _getMonthName(int month) {
    const months = ['Jan', 'Feb', 'Mar', 'Apr', 'Mei', 'Jun', 'Jul', 'Agu', 'Sep', 'Okt', 'Nov', 'Des'];
    return months[month - 1];
  }
}