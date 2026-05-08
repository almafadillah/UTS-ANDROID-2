import 'package:flutter/material.dart';

class CreateWarningLetter extends StatefulWidget {
  const CreateWarningLetter({super.key});

  @override
  State<CreateWarningLetter> createState() => _CreateWarningLetterState();
}

class _CreateWarningLetterState extends State<CreateWarningLetter> {
  int _currentStep = 0;
  String? _selectedEmployee;
  String? _selectedSPType;
  
  // Warna Tema HRFlow
  final Color primaryPurple = const Color(0xFF520085);
  final Color lightPurple = const Color(0xFF9E8DED);

  final _dateController = TextEditingController();
  final _typeController = TextEditingController();
  final _descController = TextEditingController();
  final _actionController = TextEditingController();

  final List<String> employees = ['Alma Fadillah', 'Olin', 'Siti Juweriyah', 'Chandra Septiadi'];
  final List<String> spTypes = ['SP 1 - Teguran Tertulis', 'SP 2 - Peringatan Resmi', 'SP 3 - Pengakhiran'];

  void _nextStep() {
    if (_currentStep == 0) {
      if (_selectedEmployee == null || _selectedSPType == null) {
        _showError('Pilih karyawan dan jenis SP terlebih dahulu');
        return;
      }
    }
    if (_currentStep == 1) {
      if (_dateController.text.isEmpty || _typeController.text.isEmpty) {
        _showError('Tanggal dan jenis pelanggaran wajib diisi');
        return;
      }
    }
    setState(() { if (_currentStep < 2) _currentStep++; });
  }

  void _showError(String message) {
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(message), backgroundColor: Colors.redAccent));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        foregroundColor: primaryPurple,
        elevation: 0,
        centerTitle: true,
        title: const Text('Buat Surat Peringatan', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18)),
      ),
      body: Column(
        children: [
          // Custom Step Indicator
          Container(
            padding: const EdgeInsets.symmetric(vertical: 20, horizontal: 40),
            child: Row(
              children: [
                _buildStepCircle(0, Icons.person),
                _buildStepLine(0),
                _buildStepCircle(1, Icons.edit_note),
                _buildStepLine(1),
                _buildStepCircle(2, Icons.visibility),
              ],
            ),
          ),

          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.symmetric(horizontal: 24),
              child: _currentStep == 0 ? _buildStep1() : _currentStep == 1 ? _buildStep2() : _buildStep3(),
            ),
          ),

          // Bottom Navigation
          Padding(
            padding: const EdgeInsets.all(24),
            child: Row(
              children: [
                if (_currentStep > 0)
                  Expanded(
                    child: OutlinedButton(
                      onPressed: () => setState(() => _currentStep--),
                      style: OutlinedButton.styleFrom(
                        padding: const EdgeInsets.symmetric(vertical: 15),
                        side: BorderSide(color: lightPurple),
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                      ),
                      child: Text('Kembali', style: TextStyle(color: primaryPurple)),
                    ),
                  ),
                if (_currentStep > 0) const SizedBox(width: 12),
                Expanded(
                  child: ElevatedButton(
                    onPressed: _currentStep < 2 ? _nextStep : _submit,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: primaryPurple,
                      padding: const EdgeInsets.symmetric(vertical: 15),
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                    ),
                    child: Text(_currentStep < 2 ? 'Lanjut' : 'Terbitkan SP', style: const TextStyle(color: Colors.white)),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildStepCircle(int index, IconData icon) {
    bool isCompleted = _currentStep > index;
    bool isActive = _currentStep == index;
    return CircleAvatar(
      radius: 20,
      backgroundColor: isCompleted || isActive ? primaryPurple : Colors.grey[200],
      child: Icon(icon, color: isCompleted || isActive ? Colors.white : Colors.grey, size: 20),
    );
  }

  Widget _buildStepLine(int index) {
    return Expanded(
      child: Container(
        height: 2,
        color: _currentStep > index ? primaryPurple : Colors.grey[200],
      ),
    );
  }

  Widget _buildStep1() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildLabel('Pilih Karyawan'),
        _buildDropdown(employees, _selectedEmployee, 'Cari Karyawan...', (v) => setState(() => _selectedEmployee = v)),
        const SizedBox(height: 24),
        _buildLabel('Tingkat Peringatan'),
        _buildDropdown(spTypes, _selectedSPType, 'Pilih Jenis SP', (v) => setState(() => _selectedSPType = v)),
      ],
    );
  }

  Widget _buildStep2() {
    return Column(
      children: [
        _buildTextField('Tanggal Kejadian', _dateController, isDate: true),
        const SizedBox(height: 16),
        _buildTextField('Subjek Pelanggaran', _typeController, hint: 'Contoh: Indisipliner Presensi'),
        const SizedBox(height: 16),
        _buildTextField('Deskripsi Detail', _descController, maxLines: 3),
        const SizedBox(height: 16),
        _buildTextField('Tindakan Perbaikan', _actionController, maxLines: 2),
      ],
    );
  }

  Widget _buildStep3() {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: lightPurple.withOpacity(0.05),
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: lightPurple.withOpacity(0.2)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Preview Dokumen', style: TextStyle(fontWeight: FontWeight.bold, color: primaryPurple)),
          const Divider(height: 30),
          _previewItem('Nama Karyawan', _selectedEmployee),
          _previewItem('Jenis Surat', _selectedSPType),
          _previewItem('Tanggal', _dateController.text),
          _previewItem('Pelanggaran', _typeController.text),
          _previewItem('Deskripsi', _descController.text),
        ],
      ),
    );
  }

  Widget _buildLabel(String text) => Padding(
    padding: const EdgeInsets.only(bottom: 8),
    child: Text(text, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14)),
  );

  Widget _buildDropdown(List<String> items, String? value, String hint, Function(String?) onChanged) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      decoration: BoxDecoration(color: Colors.grey[100], borderRadius: BorderRadius.circular(16)),
      child: DropdownButton<String>(
        isExpanded: true, value: value, hint: Text(hint), underline: const SizedBox(),
        items: items.map((e) => DropdownMenuItem(value: e, child: Text(e))).toList(),
        onChanged: onChanged,
      ),
    );
  }

  Widget _buildTextField(String label, TextEditingController controller, {bool isDate = false, int maxLines = 1, String? hint}) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildLabel(label),
        TextField(
          controller: controller,
          maxLines: maxLines,
          readOnly: isDate,
          onTap: isDate ? () async {
            DateTime? picked = await showDatePicker(context: context, initialDate: DateTime.now(), firstDate: DateTime(2025), lastDate: DateTime.now());
            if (picked != null) controller.text = "${picked.day}-${picked.month}-${picked.year}";
          } : null,
          decoration: InputDecoration(
            hintText: hint,
            filled: true,
            fillColor: Colors.grey[100],
            suffixIcon: isDate ? const Icon(Icons.calendar_month) : null,
            border: OutlineInputBorder(borderRadius: BorderRadius.circular(16), borderSide: BorderSide.none),
          ),
        ),
      ],
    );
  }

  Widget _previewItem(String label, String? val) => Padding(
    padding: const EdgeInsets.only(bottom: 12),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label, style: const TextStyle(fontSize: 11, color: Colors.grey)),
        Text(val ?? '-', style: const TextStyle(fontWeight: FontWeight.w600)),
      ],
    ),
  );

  void _submit() {
    Navigator.pushReplacement(context, MaterialPageRoute(builder: (context) => WarningLetterSuccess(name: _selectedEmployee!)));
  }
}

class WarningLetterSuccess extends StatelessWidget {
  final String name;
  const WarningLetterSuccess({super.key, required this.name});

  @override
  Widget build(BuildContext context) {
    final Color primaryPurple = const Color(0xFF520085);
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.all(32),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Spacer(),
            CircleAvatar(
              radius: 50,
              backgroundColor: Colors.green[50],
              child: const Icon(Icons.check_circle, size: 80, color: Colors.green),
            ),
            const SizedBox(height: 24),
            const Text('Berhasil Diterbitkan!', style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
            const SizedBox(height: 12),
            Text('Surat Peringatan untuk $name telah berhasil diproses oleh sistem.', textAlign: TextAlign.center, style: const TextStyle(color: Colors.black54)),
            const Spacer(),
            ElevatedButton(
              onPressed: () => Navigator.pop(context),
              style: ElevatedButton.styleFrom(
                backgroundColor: primaryPurple,
                minimumSize: const Size(double.infinity, 55),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
              ),
              child: const Text('Kembali ke Dashboard', style: TextStyle(color: Colors.white)),
            ),
          ],
        ),
      ),
    );
  }
}