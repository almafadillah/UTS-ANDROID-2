import 'package:flutter/material.dart';

class DataKaryawan extends StatefulWidget {
  const DataKaryawan({super.key});

  @override
  State<DataKaryawan> createState() => _DataKaryawanState();
}

class _DataKaryawanState extends State<DataKaryawan> {
  // Warna Tema HRFlow
  final Color primaryPurple = const Color(0xFF520085); // Ungu Tua
  final Color lightPurple = const Color(0xFF9E8DED);   // Ungu Muda

  final List<Map<String, String>> employees = [
    {'name': 'Alma Fadillah', 'id': 'KB0121', 'dept': 'Content Production'},
    {'name': 'Olin', 'id': 'KB0220', 'dept': 'Marketing'},
    {'name': 'Siti Juweriyah', 'id': 'KB0315', 'dept': 'CS Percetakan & QC'},
    {'name': 'Chandra Septiadi', 'id': 'KB0414', 'dept': 'Desainer grafis'},
  ];

  late List<Map<String, String>> filteredEmployees;
  final TextEditingController _searchController = TextEditingController();

  @override
  void initState() {
    super.initState();
    filteredEmployees = employees;
    _searchController.addListener(_filterEmployees);
  }

  void _filterEmployees() {
    final query = _searchController.text.toLowerCase();
    setState(() {
      filteredEmployees = employees
          .where((emp) =>
              emp['name']!.toLowerCase().contains(query) ||
              emp['id']!.toLowerCase().contains(query))
          .toList();
    });
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: lightPurple, // Background Ungu Muda
      appBar: AppBar(
        backgroundColor: Colors.white,
        foregroundColor: primaryPurple,
        elevation: 0,
        centerTitle: true,
        title: const Text('Data Karyawan', style: TextStyle(fontWeight: FontWeight.bold)),
        shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(bottom: Radius.circular(20)),
        ),
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 24),
            child: Column(
              children: [
                // 🔍 Search field dengan style modern
                Container(
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(16),
                    boxShadow: [
                      BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 10, offset: const Offset(0, 4))
                    ],
                  ),
                  child: TextField(
                    controller: _searchController,
                    decoration: InputDecoration(
                      hintText: 'Cari Nama atau ID...',
                      hintStyle: TextStyle(color: Colors.grey.shade400),
                      border: InputBorder.none,
                      prefixIcon: Icon(Icons.search, color: lightPurple),
                      contentPadding: const EdgeInsets.symmetric(vertical: 15),
                    ),
                  ),
                ),
                const SizedBox(height: 16),
                
                // 🏷️ Filter Buttons
                Row(
                  children: [
                    _buildQuickFilter('Semua', true),
                    const SizedBox(width: 10),
                    _buildQuickFilter('Aktif', false),
                    const SizedBox(width: 10),
                    _buildQuickFilter('Cuti', false),
                  ],
                ),
              ],
            ),
          ),

          // 👥 Employee list
          Expanded(
            child: filteredEmployees.isEmpty
                ? Center(
                    child: Text('Karyawan tidak ditemukan', style: TextStyle(color: Colors.white.withOpacity(0.8))))
                : ListView.builder(
                    padding: const EdgeInsets.symmetric(horizontal: 20),
                    itemCount: filteredEmployees.length,
                    itemBuilder: (context, index) {
                      final emp = filteredEmployees[index];
                      return _buildEmployeeCard(emp);
                    },
                  ),
          ),
        ],
      ),
    );
  }

  Widget _buildQuickFilter(String label, bool isSelected) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
      decoration: BoxDecoration(
        color: isSelected ? primaryPurple : Colors.white.withOpacity(0.2),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: Colors.white, width: 1),
      ),
      child: Text(
        label,
        style: const TextStyle(color: Colors.white, fontSize: 12),
      ),
    );
  }

  Widget _buildEmployeeCard(Map<String, String> emp) {
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 8, offset: const Offset(0, 4))
        ],
      ),
      child: ListTile(
        contentPadding: const EdgeInsets.all(12),
        leading: CircleAvatar(
          radius: 28,
          backgroundColor: lightPurple.withOpacity(0.2),
          child: Text(
            emp['name']![0].toUpperCase(),
            style: TextStyle(color: primaryPurple, fontWeight: FontWeight.bold, fontSize: 20),
          ),
        ),
        title: Text(
          emp['name']!,
          style: TextStyle(fontWeight: FontWeight.bold, color: primaryPurple, fontSize: 15),
        ),
        subtitle: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 4),
            Text("ID: ${emp['id']!}", style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w600)),
            Text(emp['dept']!, style: const TextStyle(fontSize: 12, color: Colors.black54)),
          ],
        ),
        trailing: Container(
          padding: const EdgeInsets.all(8),
          decoration: BoxDecoration(
            color: lightPurple.withOpacity(0.1),
            shape: BoxShape.circle,
          ),
          child: Icon(Icons.arrow_forward_ios, size: 14, color: lightPurple),
        ),
        onTap: () {
          // Navigasi ke detail jika perlu
        },
      ),
    );
  }
}