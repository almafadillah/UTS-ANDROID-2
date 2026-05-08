import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../providers/pengajuan_provider.dart';
import '../../models/pengajuan_model.dart';

class FormPengajuan extends StatefulWidget {
  final String initialJenis;

  const FormPengajuan({super.key, this.initialJenis = 'Cuti'});

  @override
  // ignore: library_private_types_in_public_api
  _FormPengajuanState createState() => _FormPengajuanState();
}

class _FormPengajuanState extends State<FormPengajuan> {
  final _formKey = GlobalKey<FormState>();
  late String _jenis;
  final _keteranganController = TextEditingController();
  final _nominalController = TextEditingController();
  DateTime? _startDate;
  DateTime? _endDate;
  DateTime? _izinDate;

  @override
  void initState() {
    super.initState();
    _jenis = widget.initialJenis;
    _initializeDates();
  }

  void _initializeDates() {
    final now = DateTime.now();
    if (_jenis == 'Cuti') {
      _startDate = now;
      _endDate = now.add(const Duration(days: 1));
      _izinDate = null;
    } else if (_jenis == 'Izin') {
      _startDate = null;
      _endDate = null;
      _izinDate = now;
    } else {
      _startDate = null;
      _endDate = null;
      _izinDate = null;
    }
  }

  @override
  void dispose() {
    _keteranganController.dispose();
    _nominalController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.white,
        foregroundColor: Colors.black,
        elevation: 0,
        title: const Text('Buat Pengajuan'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Form(
          key: _formKey,
          child: ListView(
            children: [
              Text(
                'Form Pengajuan $_jenis',
                style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 24),
              if (_jenis == 'Cuti') ...[
                _buildDateField(
                  label: 'Tanggal Mulai',
                  date: _startDate,
                  onTap: () async {
                    final date = await _pickDate(context, _startDate);
                    if (date != null) setState(() => _startDate = date);
                  },
                ),
                const SizedBox(height: 16),
                _buildDateField(
                  label: 'Tanggal Selesai',
                  date: _endDate,
                  onTap: () async {
                    final date = await _pickDate(context, _endDate);
                    if (date != null) setState(() => _endDate = date);
                  },
                ),
                const SizedBox(height: 20),
                TextFormField(
                  controller: _keteranganController,
                  maxLines: 4,
                  decoration: const InputDecoration(
                    labelText: 'Alasan Cuti',
                    alignLabelWithHint: true,
                  ),
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'Alasan cuti tidak boleh kosong';
                    }
                    if (_startDate != null && _endDate != null && _endDate!.isBefore(_startDate!)) {
                      return 'Tanggal selesai harus setelah tanggal mulai';
                    }
                    return null;
                  },
                ),
              ] else if (_jenis == 'Izin') ...[
                _buildDateField(
                  label: 'Tanggal Izin',
                  date: _izinDate,
                  onTap: () async {
                    final date = await _pickDate(context, _izinDate);
                    if (date != null) setState(() => _izinDate = date);
                  },
                ),
                const SizedBox(height: 20),
                TextFormField(
                  controller: _keteranganController,
                  maxLines: 4,
                  decoration: const InputDecoration(
                    labelText: 'Alasan Izin',
                    alignLabelWithHint: true,
                  ),
                  validator: (value) => value == null || value.isEmpty ? 'Alasan izin tidak boleh kosong' : null,
                ),
              ] else if (_jenis == 'Kasbon') ...[
                TextFormField(
                  controller: _nominalController,
                  keyboardType: const TextInputType.numberWithOptions(decimal: true),
                  decoration: const InputDecoration(labelText: 'Nominal Kasbon'),
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'Nominal tidak boleh kosong';
                    }
                    final amount = double.tryParse(value.replaceAll(',', '.'));
                    if (amount == null || amount <= 0) {
                      return 'Nominal harus angka positif';
                    }
                    return null;
                  },
                ),
                const SizedBox(height: 20),
                TextFormField(
                  controller: _keteranganController,
                  maxLines: 4,
                  decoration: const InputDecoration(
                    labelText: 'Keperluan Kasbon',
                    alignLabelWithHint: true,
                  ),
                  validator: (value) => value == null || value.isEmpty ? 'Alasan kasbon tidak boleh kosong' : null,
                ),
              ],
              const SizedBox(height: 32),
              ElevatedButton(
                onPressed: () {
                  if (_formKey.currentState!.validate()) {
                    final pengajuan = Pengajuan(
                      id: DateTime.now().millisecondsSinceEpoch.toString(),
                      jenis: _jenis,
                      status: 'Pending',
                      keterangan: _keteranganController.text.trim(),
                      tanggal: DateTime.now(),
                      nominal: _jenis == 'Kasbon'
                          ? double.parse(_nominalController.text.replaceAll(',', '.'))
                          : null,
                    );
                    context.read<PengajuanProvider>().tambahPengajuan(pengajuan);
                    Navigator.pop(context);
                  }
                },
                child: const Padding(
                  padding: EdgeInsets.symmetric(vertical: 16),
                  child: Text('Kirim Pengajuan', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Future<DateTime?> _pickDate(BuildContext context, DateTime? currentDate) async {
    final now = DateTime.now();
    return await showDatePicker(
      context: context,
      initialDate: currentDate ?? now,
      firstDate: DateTime(now.year - 2),
      lastDate: DateTime(now.year + 2),
    );
  }

  Widget _buildDateField({
    required String label,
    required DateTime? date,
    required VoidCallback onTap,
  }) {
    return InkWell(
      onTap: onTap,
      child: InputDecorator(
        decoration: InputDecoration(
          labelText: label,
          border: OutlineInputBorder(borderRadius: BorderRadius.circular(18)),
        ),
        child: Text(
          date != null ? '${date.day}/${date.month}/${date.year}' : 'Pilih tanggal',
          style: TextStyle(
            fontSize: 16,
            color: date != null ? Colors.black87 : Colors.black45,
          ),
        ),
      ),
    );
  }
}
