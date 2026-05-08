import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../providers/notifikasi_provider.dart';

class NotifikasiScreen extends StatelessWidget {
  const NotifikasiScreen({super.key});

  // Warna sesuai tema HRFlow
  final Color primaryPurple = const Color(0xFF520085); // Ungu Tua
  final Color lightPurple = const Color(0xFF9E8DED);   // Ungu Muda

  @override
  Widget build(BuildContext context) {
    final notifikasiList = context.watch<NotifikasiProvider>().list;

    return Scaffold(
      backgroundColor: lightPurple, // Latar belakang ungu muda sesuai desain
      appBar: AppBar(
        backgroundColor: Colors.white,
        foregroundColor: primaryPurple,
        elevation: 0,
        centerTitle: true,
        title: const Text(
          'Informasi & Notifikasi',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(bottom: Radius.circular(20)),
        ),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new, size: 20),
          onPressed: () => Navigator.of(context).pop(),
        ),
      ),
      body: notifikasiList.isEmpty
          ? Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.notifications_off_outlined, size: 80, color: Colors.white.withOpacity(0.5)),
                  const SizedBox(height: 16),
                  const Text(
                    'Belum ada notifikasi',
                    style: TextStyle(color: Colors.white, fontSize: 16),
                  ),
                ],
              ),
            )
          : ListView.builder(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 24),
              itemCount: notifikasiList.length,
              itemBuilder: (context, index) {
                final notif = notifikasiList[index];
                return _buildNotifyItem(
                  notif.pesan,
                  'Diterima pada ${notif.waktu}',
                  notif.waktu.toString().split(' ')[0],
                  isUrgent: false, // Default false
                );
              },
            ),
    );
  }

  Widget _buildNotifyItem(String title, String desc, String date, {required bool isUrgent}) {
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(18),
        child: IntrinsicHeight(
          child: Row(
            children: [
              // Indikator Warna di samping kiri
              Container(
                width: 6,
                color: isUrgent ? Colors.redAccent : primaryPurple,
              ),
              Expanded(
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Expanded(
                            child: Text(
                              title,
                              style: TextStyle(
                                fontWeight: FontWeight.bold,
                                fontSize: 16,
                                color: primaryPurple,
                              ),
                            ),
                          ),
                          Icon(
                            isUrgent ? Icons.error_outline : Icons.notifications_active_outlined,
                            size: 18,
                            color: isUrgent ? Colors.redAccent : lightPurple,
                          ),
                        ],
                      ),
                      const SizedBox(height: 6),
                      Text(
                        desc,
                        style: const TextStyle(color: Colors.black87, fontSize: 14),
                      ),
                      const Divider(height: 20),
                      Row(
                        children: [
                          const Icon(Icons.access_time, size: 14, color: Colors.grey),
                          const SizedBox(width: 4),
                          Text(
                            date,
                            style: const TextStyle(fontSize: 12, color: Colors.grey),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}