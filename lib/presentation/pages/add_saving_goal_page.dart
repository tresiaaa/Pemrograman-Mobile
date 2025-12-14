import 'package:flutter/material.dart';

class AddSavingGoalPage extends StatefulWidget {
  const AddSavingGoalPage({super.key});

  @override
  State<AddSavingGoalPage> createState() => _AddSavingGoalPageState();
}

class _AddSavingGoalPageState extends State<AddSavingGoalPage> {
  String _name = 'Liburan ke Bali';
  String _targetAmount = '20,000,000';
  String _startDate = '06/10/2025';
  String _endDate = '06/10/2026';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: const Text(
          'Buat Tujuan',
          style: TextStyle(
            fontFamily: 'Poppins',
            fontWeight: FontWeight.bold,
            color: Colors.white,
          ),
        ),
        backgroundColor: const Color(0xFF1565C0),
        foregroundColor: Colors.white,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Savings',
              style: TextStyle(
                fontFamily: 'Poppins',
                fontSize: 36,
                fontWeight: FontWeight.bold,
                color: Colors.black87,
              ),
            ),
            const SizedBox(height: 30),

            _buildInputField(
              'Nama Tujuan :',
              _name,
              Icons.title,
                  (value) => setState(() => _name = value),
            ),
            _buildInputField(
              'Jumlah Tujuan :',
              'Rp $_targetAmount',
              Icons.attach_money,
                  (value) => setState(() => _targetAmount = value.replaceAll('Rp ', '').replaceAll('.', '')),
            ),
            _buildInputField(
              'Memulai :',
              _startDate,
              Icons.calendar_today,
                  (value) => setState(() => _startDate = value),
              isDate: true,
            ),
            _buildInputField(
              'Akhir :',
              _endDate,
              Icons.event,
                  (value) => setState(() => _endDate = value),
              isDate: true,
            ),

            const SizedBox(height: 50),

            Center(
              child: ElevatedButton(
                onPressed: () {
                  // TODO: Logika Simpan Tujuan Tabungan
                  Navigator.pop(context);
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF1565C0),
                  foregroundColor: Colors.white,
                  minimumSize: const Size(double.infinity, 50),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                child: const Text(
                  'SAVE GOAL',
                  style: TextStyle(
                    fontFamily: 'Poppins',
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildInputField(
      String label,
      String initialValue,
      IconData icon,
      Function(String) onChanged,
      {bool isDate = false}
      ) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 15),
      child: Row(
        children: [
          SizedBox(
            width: 120,
            child: Text(
              label,
              style: const TextStyle(fontFamily: 'Poppins', fontSize: 16, color: Colors.black87),
            ),
          ),
          const Text('...', style: TextStyle(color: Colors.grey)),
          const SizedBox(width: 10),
          Expanded(
            child: GestureDetector(
              onTap: isDate ? () => _selectDate(context, onChanged) : null,
              child: isDate
                  ? Text(
                initialValue,
                style: const TextStyle(fontFamily: 'Poppins', fontSize: 16, fontWeight: FontWeight.w600),
              )
                  : TextFormField(
                initialValue: initialValue,
                onChanged: onChanged,
                style: const TextStyle(fontFamily: 'Poppins', fontSize: 16, fontWeight: FontWeight.w600),
                decoration: const InputDecoration(
                  border: InputBorder.none,
                  contentPadding: EdgeInsets.zero,
                  isDense: true,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Future<void> _selectDate(BuildContext context, Function(String) onChanged) async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime(2000),
      lastDate: DateTime(2030),
    );
    if (picked != null) {
      final formattedDate = "${picked.day.toString().padLeft(2, '0')}/${picked.month.toString().padLeft(2, '0')}/${picked.year}";
      onChanged(formattedDate);
    }
  }
}