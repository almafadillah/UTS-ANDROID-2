import 'package:flutter/material.dart';
import 'create_warning_letter.dart';

class SuratPeringatanScreen extends StatefulWidget {
  const SuratPeringatanScreen({super.key});

  @override
  State<SuratPeringatanScreen> createState() => _SuratPeringatanScreenState();
}

class _SuratPeringatanScreenState extends State<SuratPeringatanScreen> {
  String _selectedFilter = 'Semua';

  // Warna Tema HRFlow
  final Color primaryPurple = const Color(0xFF520085);
  final Color lightPurple = const Color(0xFF9E8DED);

  final List<Map<String, String>> warningLetters = [
    {
      'name': 'Alma Fadillah',
      'type': 'SP 1',
      'date': '30 April 2026',
      'reason': 'Terlambat Bekerja 3x',
      'status': 'Aktif'
    },
    {
      'name': 'Olin',
      'type': 'SP 2',
      'date': '02 Mei 2026',
      'reason': 'Pelanggaran SOP',
      'status': 'Aktif'
    },
    {
      'name': 'Chandra Septiadi',
      'type': 'SP 3',
      'date': '30 April 2026',
      'reason': 'Tanpa Keterangan 3x',
      'status': 'Selesai'
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: lightPurple, // Latar belakang ungu muda
      appBar: AppBar(
        backgroundColor: Colors.white,
        foregroundColor: primaryPurple,
        elevation: 0,
        centerTitle: true,
        title: const Text('Surat Peringatan', style: TextStyle(fontWeight: FontWeight.bold)),
        shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(bottom: Radius.circular(20)),
        ),
      ),
      body: Column(
        children: [
          // Filter tabs modern
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 20, horizontal: 16),
            child: SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(
                children: ['Semua', 'SP 1', 'SP 2', 'SP 3']
                    .map((label) => Padding(
                          padding: const EdgeInsets.only(right: 10),
                          child: _buildFilterTab(label),
                        ))
                    .toList(),
              ),
            ),
          ),
          
          // List surat peringatan
          Expanded(
            child: _getFilteredLetters().isEmpty
                ? const Center(child: Text('Tidak ada surat peringatan', style: TextStyle(color: Colors.white)))
                : ListView.builder(
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    itemCount: _getFilteredLetters().length,
                    itemBuilder: (context, index) {
                      final letter = _getFilteredLetters()[index];
                      return _buildLetterCard(context, letter);
                    },
                  ),
          ),
        ],
      ),
      // Floating Action Button yang disesuaikan
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => const CreateWarningLetter()),
          );
        },
        backgroundColor: primaryPurple,
        icon: const Icon(Icons.add, color: Colors.white),
        label: const Text('Buat Surat', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
      ),
    );
  }

  Widget _buildFilterTab(String label) {
    final isSelected = _selectedFilter == label;
    return GestureDetector(
      onTap: () => setState(() => _selectedFilter = label),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 10),
        decoration: BoxDecoration(
          color: isSelected ? primaryPurple : Colors.white.withOpacity(0.3),
          borderRadius: BorderRadius.circular(15),
          border: Border.all(color: Colors.white, width: 1),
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

  Widget _buildLetterCard(BuildContext context, Map<String, String> letter) {
    final isCompleted = letter['status'] == 'Selesai';
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 10, offset: const Offset(0, 4))
        ],
      ),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                CircleAvatar(
                  radius: 26,
                  backgroundColor: lightPurple.withOpacity(0.2),
                  child: Text(
                    letter['name']![0].toUpperCase(),
                    style: TextStyle(color: primaryPurple, fontWeight: FontWeight.bold, fontSize: 18),
                  ),
                ),
                const SizedBox(width: 14),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        letter['name']!,
                        style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16, color: primaryPurple),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        '${letter['type']} • ${letter['date']!}',
                        style: const TextStyle(color: Colors.black54, fontSize: 12),
                      ),
                    ],
                  ),
                ),
                // Status Badge
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                  decoration: BoxDecoration(
                    color: isCompleted ? Colors.green.withOpacity(0.1) : Colors.red.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Text(
                    letter['status']!,
                    style: TextStyle(
                      color: isCompleted ? Colors.green : Colors.red,
                      fontWeight: FontWeight.bold,
                      fontSize: 11,
                    ),
                  ),
                ),
              ],
            ),
            const Divider(height: 24),
            Row(
              children: [
                const Icon(Icons.info_outline, size: 16, color: Colors.grey),
                const SizedBox(width: 6),
                Expanded(
                  child: Text(
                    letter['reason']!,
                    style: const TextStyle(color: Colors.black87, fontSize: 13, fontStyle: FontStyle.italic),
                  ),
                ),
                TextButton(
                  onPressed: () {},
                  child: Text('Detail', style: TextStyle(color: lightPurple, fontWeight: FontWeight.bold)),
                )
              ],
            ),
          ],
        ),
      ),
    );
  }

  List<Map<String, String>> _getFilteredLetters() {
    if (_selectedFilter == 'Semua') {
      return warningLetters;
    }
    return warningLetters.where((letter) => letter['type'] == _selectedFilter).toList();
  }
}