import 'dart:io';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:image_picker/image_picker.dart';
import 'package:permission_handler/permission_handler.dart';
import '../../providers/absensi_provider.dart';

class AbsensiScreen extends StatefulWidget {
  const AbsensiScreen({super.key});

  @override
  State<AbsensiScreen> createState() => _AbsensiScreenState();
}

class _AbsensiScreenState extends State<AbsensiScreen> {
  final ImagePicker _picker = ImagePicker();
  XFile? image;
  bool isLoading = false;

  // Warna HRFlow
  final Color primaryPurple = const Color(0xFF520085); // Ungu Tua
  final Color lightPurple = const Color(0xFF9E8DED);   // Ungu Muda

  Future<bool> _ensureCameraPermission() async {
    final status = await Permission.camera.status;
    if (status.isGranted) return true;

    final result = await Permission.camera.request();
    if (result.isGranted) return true;

    if (result.isPermanentlyDenied) {
      await openAppSettings();
    }
    return false;
  }

  Future<void> _takePhoto() async {
    final hasPermission = await _ensureCameraPermission();
    if (!hasPermission) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Izin kamera diperlukan.')),
      );
      return;
    }

    final result = await _picker.pickImage(
      source: ImageSource.camera,
      imageQuality: 80,
      maxWidth: 1080,
    );

    if (result != null) {
      setState(() => image = result);
    }
  }

  Future<void> _checkIn() async {
    if (image == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Ambil foto selfie terlebih dahulu!')),
      );
      return;
    }

    try {
      setState(() => isLoading = true);
      await context.read<AbsensiProvider>().checkIn(imagePath: image!.path);

      setState(() {
        image = null;
        isLoading = false;
      });

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Check In berhasil 🚀')),
      );
    } catch (e) {
      setState(() => isLoading = false);
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Error: $e')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final data = context.watch<AbsensiProvider>().data;

    return Scaffold(
      backgroundColor: lightPurple, // Latar belakang ungu muda
      appBar: AppBar(
        backgroundColor: Colors.white,
        foregroundColor: primaryPurple,
        elevation: 0,
        title: const Text('Absensi Karyawan', style: TextStyle(fontWeight: FontWeight.bold)),
        centerTitle: true,
        shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(bottom: Radius.circular(20)),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            /// 📸 Preview Foto Card
            Container(
              padding: const EdgeInsets.all(15),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(25),
                boxShadow: [
                  BoxShadow(color: Colors.black.withOpacity(0.1), blurRadius: 10, offset: const Offset(0, 5))
                ],
              ),
              child: Column(
                children: [
                  Container(
                    height: 180,
                    width: double.infinity,
                    decoration: BoxDecoration(
                      color: Colors.grey[100],
                      borderRadius: BorderRadius.circular(16),
                      border: Border.all(color: Colors.grey.shade300),
                    ),
                    child: image != null
                        ? ClipRRect(
                            borderRadius: BorderRadius.circular(16),
                            child: Image.file(File(image!.path), fit: BoxFit.cover),
                          )
                        : Icon(Icons.face_retouching_natural, size: 60, color: lightPurple),
                  ),
                  const SizedBox(height: 16),
                  
                  // Tombol Ambil Foto (Outline Style)
                  SizedBox(
                    width: double.infinity,
                    child: OutlinedButton.icon(
                      onPressed: _takePhoto,
                      icon: const Icon(Icons.camera_alt),
                      label: const Text("Ambil Selfie"),
                      style: OutlinedButton.styleFrom(
                        foregroundColor: primaryPurple,
                        side: BorderSide(color: primaryPurple),
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                        padding: const EdgeInsets.symmetric(vertical: 12),
                      ),
                    ),
                  ),
                  const SizedBox(height: 10),
                  
                  // Tombol Check In (Solid Style - Like Login Button)
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      onPressed: isLoading ? null : _checkIn,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: primaryPurple,
                        foregroundColor: Colors.white,
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                        padding: const EdgeInsets.symmetric(vertical: 15),
                        elevation: 0,
                      ),
                      child: isLoading
                          ? const SizedBox(height: 20, width: 20, child: CircularProgressIndicator(color: Colors.white, strokeWidth: 2))
                          : const Text("Check In Sekarang", style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 25),

            Row(
              children: const [
                Icon(Icons.history, color: Colors.white),
                SizedBox(width: 8),
                Text("Riwayat Absensi", style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 18)),
              ],
            ),
            const SizedBox(height: 12),

            /// 📋 History List
            Expanded(
              child: data.isEmpty
                  ? Center(
                      child: Text("Belum ada data absensi hari ini", 
                      style: TextStyle(color: Colors.white.withOpacity(0.8))))
                  : ListView.builder(
                      itemCount: data.length,
                      itemBuilder: (context, index) {
                        final item = data[index];
                        return Card(
                          color: Colors.white,
                          elevation: 0,
                          margin: const EdgeInsets.only(bottom: 12),
                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
                          child: ListTile(
                            contentPadding: const EdgeInsets.symmetric(horizontal: 15, vertical: 8),
                            leading: Container(
                              decoration: BoxDecoration(
                                border: Border.all(color: lightPurple, width: 2),
                                borderRadius: BorderRadius.circular(10),
                              ),
                              child: ClipRRect(
                                borderRadius: BorderRadius.circular(8),
                                child: Image.file(
                                  File(item['image']),
                                  width: 50,
                                  height: 50,
                                  fit: BoxFit.cover,
                                ),
                              ),
                            ),
                            title: Text(
                              item['time'].toString(),
                              style: TextStyle(color: primaryPurple, fontWeight: FontWeight.bold),
                            ),
                            subtitle: Text(
                              "Lokasi tercatat\nLat: ${item['lat']}, Lng: ${item['lng']}",
                              style: const TextStyle(fontSize: 11, color: Colors.black54),
                            ),
                            trailing: Icon(Icons.check_circle, color: Colors.green[400]),
                          ),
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