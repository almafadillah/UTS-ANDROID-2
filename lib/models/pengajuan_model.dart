class Pengajuan {
  final String id;
  final String jenis; // Cuti, Izin, Kasbon
  final String status; // Pending, Approved, Rejected
  final String keterangan;
  final DateTime tanggal;
  final double? nominal; // Digunakan jika jenisnya Kasbon

  Pengajuan({
    required this.id,
    required this.jenis,
    required this.status,
    required this.keterangan,
    required this.tanggal,
    this.nominal,
  });
}