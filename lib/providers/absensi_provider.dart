import 'package:flutter/material.dart';
import 'package:geolocator/geolocator.dart';

class AbsensiProvider extends ChangeNotifier {
  List<Map<String, dynamic>> data = [];

  /// 🔐 HANDLE GPS
  Future<Position> _getLocation() async {
    bool serviceEnabled = await Geolocator.isLocationServiceEnabled();
    if (!serviceEnabled) {
      throw Exception("GPS tidak aktif");
    }

    LocationPermission permission = await Geolocator.checkPermission();

    if (permission == LocationPermission.denied) {
      permission = await Geolocator.requestPermission();
    }

    if (permission == LocationPermission.deniedForever) {
      throw Exception("Permission ditolak permanen");
    }

    return await Geolocator.getCurrentPosition(
      desiredAccuracy: LocationAccuracy.high,
    );
  }

  /// 📍 CHECK IN
  Future<void> checkIn({required String imagePath}) async {
    final position = await _getLocation();

    data.insert(0, {
      "time": DateTime.now(),
      "lat": position.latitude,
      "lng": position.longitude,
      "image": imagePath,
    });

    notifyListeners();
  }
}