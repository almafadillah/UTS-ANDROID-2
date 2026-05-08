import 'package:flutter/material.dart';
import '../models/notifikasi_model.dart';

class NotifikasiProvider extends ChangeNotifier {
  List<Notifikasi> list = [];

  void tambah(String pesan) {
    list.add(Notifikasi(pesan: pesan, waktu: DateTime.now()));
    notifyListeners();
  }
}