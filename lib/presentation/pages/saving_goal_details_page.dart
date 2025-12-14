import 'package:flutter/material.dart';
import 'package:flutter_application_1/presentation/pages/saving_page.dart';

class SavingGoalDetailsPage extends StatelessWidget {
  final SavingGoal goal;
  const SavingGoalDetailsPage({super.key, required this.goal});

  // Data Dummy untuk Riwayat Tabungan
  final List<SavingGoalRecord> _records = const [
    SavingGoalRecord(date: '06/10/2025', amount: 200000, type: 'Uang tunai'),
    SavingGoalRecord(date: '07/10/2025', amount: 100000, type: 'E-money (BCA)'),
    SavingGoalRecord(date: '08/10/2025', amount: 200000, type: 'Uang tunai'),
    SavingGoalRecord(date: '08/10/2025', amount: 500000, type: 'E-money (BRI)'),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Rincian tabungan',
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
            // Header Rincian Tujuan
            _buildGoalHeader(context),
            const SizedBox(height: 20),

            // Kalender (Contoh Sederhana, mengacu pada Desain Tujuan 3)
            _buildCalendarDetails(),
            const SizedBox(height: 20),

            // Riwayat Tabungan (Mengacu pada Desain Tujuan 4)
            const Text(
              'Riwayat Tabungan',
              style: TextStyle(
                fontFamily: 'Poppins',
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: Colors.black87,
              ),
            ),
            const Divider(),

            ..._records.map((record) => _buildRecordItem(record)).toList(),
          ],
        ),
      ),
    );
  }

  Widget _buildGoalHeader(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.2),
            spreadRadius: 2,
            blurRadius: 5,
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            goal.name,
            style: const TextStyle(
              fontFamily: 'Poppins',
              fontSize: 22,
              fontWeight: FontWeight.bold,
              color: Color(0xFF1565C0),
            ),
          ),
          const SizedBox(height: 8),
          Text(
            'Target: Rp ${goal.targetAmount.toStringAsFixed(0).replaceAllMapped(RegExp(r'(\d{1,3})(?=(\d{3})+(?!\d))'), (Match m) => '${m[1]}.')}',
            style: const TextStyle(fontFamily: 'Poppins', fontSize: 16, color: Colors.grey),
          ),
          const SizedBox(height: 10),
          Text(
            'Terkumpul: Rp ${goal.currentAmount.toStringAsFixed(0).replaceAllMapped(RegExp(r'(\d{1,3})(?=(\d{3})+(?!\d))'), (Match m) => '${m[1]}.')}',
            style: const TextStyle(fontFamily: 'Poppins', fontSize: 16, fontWeight: FontWeight.w600),
          ),
        ],
      ),
    );
  }

  Widget _buildCalendarDetails() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.2),
            spreadRadius: 2,
            blurRadius: 5,
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Kalender Sederhana (sesuai desain)
          GridView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 7,
              childAspectRatio: 1.0,
              crossAxisSpacing: 4,
              mainAxisSpacing: 4,
            ),
            itemCount: 31,
            itemBuilder: (context, index) {
              final day = index + 1;
              final isSelected = day == 6 || day == 7 || day == 8; // Contoh hari menabung
              return Container(
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  color: isSelected ? const Color(0xFF64B5F6) : Colors.grey.shade100,
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Text(
                  '$day',
                  style: TextStyle(
                    fontFamily: 'Poppins',
                    color: isSelected ? Colors.white : Colors.black87,
                    fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
                  ),
                ),
              );
            },
          ),
          const Divider(height: 30),

          _buildInfoRow('Memulai', goal.startDate),
          _buildInfoRow('Berakhir', goal.endDate),
        ],
      ),
    );
  }

  Widget _buildInfoRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            '$label :',
            style: const TextStyle(fontFamily: 'Poppins', fontSize: 14, color: Colors.black54),
          ),
          Text(
            value,
            style: const TextStyle(fontFamily: 'Poppins', fontSize: 14, fontWeight: FontWeight.w600),
          ),
        ],
      ),
    );
  }

  Widget _buildRecordItem(SavingGoalRecord record) {
    String formattedAmount = record.amount.toStringAsFixed(0).replaceAllMapped(RegExp(r'(\d{1,3})(?=(\d{3})+(?!\d))'), (Match m) => '${m[1]}.');

    return Container(
      margin: const EdgeInsets.only(bottom: 15),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.1),
            spreadRadius: 1,
            blurRadius: 3,
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildDetailRow('Tanggal', record.date),
          _buildDetailRow('Jumlah', 'Rp $formattedAmount'),
          _buildDetailRow('Bentuk tabungan', record.type),
        ],
      ),
    );
  }

  Widget _buildDetailRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            '$label :',
            style: const TextStyle(fontFamily: 'Poppins', fontSize: 14, color: Colors.black54),
          ),
          Text(
            value,
            style: const TextStyle(fontFamily: 'Poppins', fontSize: 14, fontWeight: FontWeight.w600),
          ),
        ],
      ),
    );
  }
}

// Model Data SavingGoalRecord
class SavingGoalRecord {
  final String date;
  final double amount;
  final String type; // Uang tunai, E-money (BCA), E-money (BRI), etc.

  const SavingGoalRecord({
    required this.date,
    required this.amount,
    required this.type,
  });
}