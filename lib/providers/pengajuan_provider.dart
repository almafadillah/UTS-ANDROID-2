import 'package:flutter/material.dart';
import '../models/pengajuan_model.dart';

class PengajuanProvider with ChangeNotifier {
  final List<Pengajuan> _listPengajuan = [];

  List<Pengajuan> get listPengajuan => [..._listPengajuan];

  List<Pengajuan> get data => [..._listPengajuan];

  // Menghitung total kasbon yang diajukan
  double get totalKasbon {
    return _listPengajuan
        .where((p) => p.jenis == 'Kasbon' && p.status == 'Approved')
        .fold(0, (sum, item) => sum + (item.nominal ?? 0));
  }

  void approve(int index) {
    _listPengajuan[index] = Pengajuan(
      id: _listPengajuan[index].id,
      jenis: _listPengajuan[index].jenis,
      status: 'Approved',
      keterangan: _listPengajuan[index].keterangan,
      tanggal: _listPengajuan[index].tanggal,
      nominal: _listPengajuan[index].nominal,
    );
    notifyListeners();
  }

  void reject(int index) {
    _listPengajuan[index] = Pengajuan(
      id: _listPengajuan[index].id,
      jenis: _listPengajuan[index].jenis,
      status: 'Rejected',
      keterangan: _listPengajuan[index].keterangan,
      tanggal: _listPengajuan[index].tanggal,
      nominal: _listPengajuan[index].nominal,
    );
    notifyListeners();
  }

  void tambahPengajuan(Pengajuan data) {
    // Menambahkan data di urutan paling atas
    _listPengajuan.insert(0, data);
    
    // Memberitahu semua widget yang mendengarkan agar update UI
    notifyListeners();
  }
}