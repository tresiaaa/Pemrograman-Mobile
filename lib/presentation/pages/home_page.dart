import 'package:flutter/material.dart';
<<<<<<< HEAD:lib/presentation/pages/home_page.dart
import 'package:flutter_application_1/lib/calendar_page.dart';
import 'package:flutter_application_1/presentation/pages/transaction_detail_page.dart' hide TransactionDetailPage;
import 'package:flutter_application_1/presentation/pages/add_notes_page.dart';
import 'package:flutter_application_1/presentation/pages/charts_page.dart';
import 'package:flutter_application_1/presentation/pages/saving_page.dart';
import 'package:flutter_application_1/presentation/pages/profile_page.dart';
import 'package:flutter_application_1/presentation/pages/transaction_detail_page.dart';

import 'calendar_page.dart';

=======
import 'package:flutter/services.dart';
import 'package:intl/intl.dart';
import 'calendar_page.dart';
import 'profile_screen.dart';
import 'widgets/month_picker_dialog.dart';
import 'widgets/transaction_list_item.dart';
import 'models/transaction_model.dart';
import 'services/firestore_service.dart';
import 'category_selection_page.dart';
>>>>>>> 884947f104c694fe19806702c095e033c19d2ae9:lib/home_page.dart

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final FirestoreService _firestoreService = FirestoreService();
  
  int _selectedIndex = 0;
<<<<<<< HEAD:lib/presentation/pages/home_page.dart

  // Daftar halaman/body untuk Bottom Navigation Bar
  final List<Widget> _pages = <Widget>[
    const RecordsPage(), // Index 0: Tampilan Awal (Records)
    const SizedBox.shrink(), // Index 1: Add (Hanya placeholder, akan dinavigasi)
    const ChartsPage(), // Index 2
    const SavingPage(), // Index 3
    const ProfilePage(), // Index 4
=======
  String _selectedMonth = 'Sep';
  int _selectedYear = 2025;
  int _refreshKey = 0;
  
  double _totalExpense = 0;
  double _totalIncome = 0;
  double _balance = 0;
  
  final List<String> _months = [
    'Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun',
    'Jul', 'Aug', 'Sep', 'Oct', 'Nov', 'Dec'
>>>>>>> 884947f104c694fe19806702c095e033c19d2ae9:lib/home_page.dart
  ];

  @override
  void initState() {
    super.initState();
    DateTime now = DateTime.now();
    _selectedMonth = _months[now.month - 1];
    _selectedYear = now.year;
    _loadMonthlyData();
  }

  // ✅ FIXED: Tambahkan listener untuk lifecycle changes
  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    // Reload data setiap kali widget di-rebuild
    _loadMonthlyData();
  }

  Future<void> _loadMonthlyData() async {
    int monthIndex = _months.indexOf(_selectedMonth) + 1;
    
    double expense = await _firestoreService.getTotalExpenseByMonth(_selectedYear, monthIndex);
    double income = await _firestoreService.getTotalIncomeByMonth(_selectedYear, monthIndex);
    
    if (mounted) {
      setState(() {
        _totalExpense = expense;
        _totalIncome = income;
        _balance = income - expense;
        _refreshKey++;
      });
    }
  }

  void _onItemTapped(int index) {
    if (index == 1) {
<<<<<<< HEAD:lib/presentation/pages/home_page.dart
      // Navigasi ke Add Notes Page ketika tombol 'Add' ditekan
=======
>>>>>>> 884947f104c694fe19806702c095e033c19d2ae9:lib/home_page.dart
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (context) => const CategorySelectionPage(),
        ),
      ).then((_) {
        // ✅ FIXED: Selalu reload data setelah kembali dari add transaction
        _loadMonthlyData();
        
        if (mounted) {
          setState(() {
            _selectedIndex = 0;
          });
        }
      });
    } 
    else if (index == 4) {
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (context) => const ProfileScreen(),
        ),
      ).then((_) {
<<<<<<< HEAD:lib/presentation/pages/home_page.dart
        // Setelah kembali, pastikan _selectedIndex tetap di Records (0)
=======
>>>>>>> 884947f104c694fe19806702c095e033c19d2ae9:lib/home_page.dart
        setState(() {
          _selectedIndex = 0;
        });
      });
<<<<<<< HEAD:lib/presentation/pages/home_page.dart
    } else {
      // Beralih tampilan body ke halaman yang dipilih
=======
    } 
    else {
>>>>>>> 884947f104c694fe19806702c095e033c19d2ae9:lib/home_page.dart
      setState(() {
        _selectedIndex = index;
      });
    }
  }

<<<<<<< HEAD:lib/presentation/pages/home_page.dart
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,

      // Menggunakan IndexedStack agar body tidak berubah saat _selectedIndex = 1
      body: IndexedStack(
        index: _selectedIndex == 1 ? 0 : _selectedIndex,
        children: _pages,
      ),

      // Bottom Navigation Bar
      bottomNavigationBar: Container(
        decoration: BoxDecoration(
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.1),
              blurRadius: 10,
              offset: const Offset(0, -2),
            ),
          ],
        ),
        child: BottomNavigationBar(
          type: BottomNavigationBarType.fixed,
          backgroundColor: Colors.white,
          selectedItemColor: const Color(0xFF1565C0),
          unselectedItemColor: Colors.grey,
          selectedLabelStyle: const TextStyle(
            fontFamily: 'Poppins',
            fontSize: 12,
            fontWeight: FontWeight.w600,
          ),
          unselectedLabelStyle: const TextStyle(
            fontFamily: 'Poppins',
            fontSize: 12,
          ),
          currentIndex: _selectedIndex,
          onTap: _onItemTapped,
          items: const [
            BottomNavigationBarItem(
              icon: Icon(Icons.receipt_long),
              label: 'Records',
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.add_circle_outline, size: 32),
              label: 'Add',
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.pie_chart),
              label: 'Charts',
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.savings_outlined),
              label: 'Saving',
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.person_outline),
              label: 'Profile',
            ),
          ],
        ),
      ),
    );
  }
}

// =======================================================
// WIDGET RecordsPage (Berisi konten body utama)
// =======================================================
// Note: Widget ini dimasukkan di sini untuk memastikan HomePage berfungsi penuh.

class RecordsPage extends StatefulWidget {
  const RecordsPage({super.key});

  @override
  State<RecordsPage> createState() => _RecordsPageState();
}

class _RecordsPageState extends State<RecordsPage> {
  String _selectedMonth = 'Sep';
  int _selectedYear = 2025;

  final List<String> _months = [
    'Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun',
    'Jul', 'Aug', 'Sep', 'Oct', 'Nov', 'Dec'
  ];

  void _showMonthPicker() {
    String tempMonth = _selectedMonth;
    int tempYear = _selectedYear;
    bool showYearPicker = false;

    showDialog(
      context: context,
      builder: (BuildContext dialogContext) {
        return StatefulBuilder(
          builder: (BuildContext context, StateSetter setDialogState) {
            return Dialog(
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(24),
              ),
              child: Container(
                padding: const EdgeInsets.all(24),
                constraints: const BoxConstraints(maxWidth: 400),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      '${_getFullMonthName(tempMonth)} $tempYear',
                      style: const TextStyle(
                        fontFamily: 'Poppins',
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                        color: Colors.black87,
                      ),
                    ),
                    const SizedBox(height: 24),

                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        GestureDetector(
                          onTap: () {
                            setDialogState(() {
                              showYearPicker = !showYearPicker;
                            });
                          },
                          child: Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 16,
                              vertical: 8,
                            ),
                            decoration: BoxDecoration(
                              border: Border.all(color: Colors.grey.shade300),
                              borderRadius: BorderRadius.circular(8),
                            ),
                            child: Row(
                              children: [
                                Text(
                                  '$tempYear',
                                  style: const TextStyle(
                                    fontFamily: 'Poppins',
                                    fontSize: 16,
                                    fontWeight: FontWeight.w600,
                                    color: Colors.black87,
                                  ),
                                ),
                                const SizedBox(width: 8),
                                Icon(
                                  showYearPicker
                                      ? Icons.keyboard_arrow_up
                                      : Icons.keyboard_arrow_down,
                                  size: 20,
                                ),
                              ],
                            ),
                          ),
                        ),
                        if (!showYearPicker) ...[
                          const SizedBox(width: 16),
                          Row(
                            children: [
                              IconButton(
                                icon: const Icon(Icons.chevron_left),
                                onPressed: () {
                                  setDialogState(() {
                                    tempYear = tempYear - 1;
                                  });
                                },
                              ),
                              IconButton(
                                icon: const Icon(Icons.chevron_right),
                                onPressed: () {
                                  setDialogState(() {
                                    tempYear = tempYear + 1;
                                  });
                                },
                              ),
                            ],
                          ),
                        ],
                      ],
                    ),
                    const SizedBox(height: 16),

                    if (showYearPicker)
                      Container(
                        height: 200,
                        margin: const EdgeInsets.only(bottom: 16),
                        decoration: BoxDecoration(
                          border: Border.all(color: Colors.grey.shade300),
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: ListView.builder(
                          itemCount: 21,
                          itemBuilder: (context, index) {
                            final year = tempYear - 10 + index;
                            final isSelected = year == tempYear;

                            return InkWell(
                              onTap: () {
                                setDialogState(() {
                                  tempYear = year;
                                  showYearPicker = false;
                                });
                              },
                              child: Container(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 16,
                                  vertical: 12,
                                ),
                                color: isSelected
                                    ? const Color(0xFF64B5F6).withOpacity(0.3)
                                    : Colors.transparent,
                                child: Text(
                                  '$year',
                                  textAlign: TextAlign.center,
                                  style: TextStyle(
                                    fontFamily: 'Poppins',
                                    fontSize: 16,
                                    fontWeight: isSelected
                                        ? FontWeight.w600
                                        : FontWeight.normal,
                                    color: isSelected
                                        ? const Color(0xFF1976D2)
                                        : Colors.black87,
                                  ),
                                ),
                              ),
                            );
                          },
                        ),
                      ),

                    SizedBox(
                      width: 320,
                      child: GridView.count(
                        shrinkWrap: true,
                        crossAxisCount: 4,
                        childAspectRatio: 2,
                        crossAxisSpacing: 12,
                        mainAxisSpacing: 12,
                        children: _months.map((month) {
                          final isSelected = month == tempMonth;

                          return InkWell(
                            onTap: () {
                              setDialogState(() {
                                tempMonth = month;
                              });
                            },
                            child: Container(
                              decoration: BoxDecoration(
                                color: isSelected
                                    ? const Color(0xFF64B5F6)
                                    : Colors.transparent,
                                borderRadius: BorderRadius.circular(8),
                              ),
                              alignment: Alignment.center,
                              child: Text(
                                month,
                                style: TextStyle(
                                  fontFamily: 'Poppins',
                                  fontSize: 14,
                                  fontWeight: isSelected
                                      ? FontWeight.w600
                                      : FontWeight.normal,
                                  color: isSelected
                                      ? Colors.white
                                      : Colors.black87,
                                ),
                              ),
                            ),
                          );
                        }).toList(),
                      ),
                    ),
                    const SizedBox(height: 32),

                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        TextButton(
                          onPressed: () {
                            Navigator.of(dialogContext).pop();
                          },
                          style: TextButton.styleFrom(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 24,
                              vertical: 12,
                            ),
                          ),
                          child: const Text(
                            'Cancel',
                            style: TextStyle(
                              fontFamily: 'Poppins',
                              fontSize: 16,
                              color: Color(0xFF1976D2),
                            ),
                          ),
                        ),
                        ElevatedButton(
                          onPressed: () {
                            setState(() {
                              _selectedMonth = tempMonth;
                              _selectedYear = tempYear;
                            });
                            Navigator.of(dialogContext).pop();
                          },
                          style: ElevatedButton.styleFrom(
                            backgroundColor: const Color(0xFF1976D2),
                            foregroundColor: Colors.white,
                            padding: const EdgeInsets.symmetric(
                              horizontal: 32,
                              vertical: 12,
                            ),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12),
                            ),
                          ),
                          child: const Text(
                            'Confirm',
                            style: TextStyle(
                              fontFamily: 'Poppins',
                              fontSize: 16,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            );
=======
  void _showMonthPicker() {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return MonthPickerDialog(
          initialMonth: _selectedMonth,
          initialYear: _selectedYear,
          months: _months,
          onConfirm: (month, year) {
            setState(() {
              _selectedMonth = month;
              _selectedYear = year;
            });
            _loadMonthlyData();
>>>>>>> 884947f104c694fe19806702c095e033c19d2ae9:lib/home_page.dart
          },
        );
      },
    );
  }

  String _formatCurrency(double amount) {
    final formatter = NumberFormat.currency(
      locale: 'id_ID',
      symbol: '',
      decimalDigits: 0,
    );
    return formatter.format(amount);
  }

<<<<<<< HEAD:lib/presentation/pages/home_page.dart
=======
  @override
  Widget build(BuildContext context) {
    SystemChrome.setSystemUIOverlayStyle(
      const SystemUiOverlayStyle(
        statusBarColor: Colors.transparent,
        statusBarIconBrightness: Brightness.light,
      ),
    );

    return Scaffold(
      backgroundColor: Colors.white,
      extendBodyBehindAppBar: true,
      body: Column(
        children: [
          // ✅ FIXED: Header dengan data yang ter-update otomatis
          Container(
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [
                  Color(0xFF0D47A1),
                  Color(0xFF1565C0),
                ],
              ),
            ),
            padding: EdgeInsets.fromLTRB(
              20,
              MediaQuery.of(context).padding.top + 10,
              20,
              20,
            ),
            child: Column(
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Spacer(),
                    const Text(
                      'Teman Finansial',
                      style: TextStyle(
                        fontFamily: 'Poppins',
                        fontSize: 20,
                        fontWeight: FontWeight.w600,
                        color: Colors.white,
                      ),
                    ),
                    const Spacer(),
                    GestureDetector(
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => const CalendarPage(),
                          ),
                        ).then((_) {
                          _loadMonthlyData();
                        });
                      },
                      child: Container(
                        padding: const EdgeInsets.all(8),
                        decoration: BoxDecoration(
                          color: Colors.white.withOpacity(0.2),
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: const Icon(
                          Icons.calendar_today,
                          color: Colors.white,
                          size: 20,
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 24),
                
                Row(
                  children: [
                    GestureDetector(
                      onTap: _showMonthPicker,
                      child: Container(
                        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                        decoration: BoxDecoration(
                          color: Colors.white.withOpacity(0.2),
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Row(
                          children: [
                            Text(
                              _selectedMonth,
                              style: const TextStyle(
                                fontFamily: 'Poppins',
                                fontSize: 18,
                                fontWeight: FontWeight.w600,
                                color: Colors.white,
                              ),
                            ),
                            const SizedBox(width: 8),
                            const Icon(
                              Icons.keyboard_arrow_down,
                              color: Colors.white,
                              size: 20,
                            ),
                          ],
                        ),
                      ),
                    ),
                    const SizedBox(width: 16),
                    
                    // ✅ FIXED: Display real-time calculated values
                    Expanded(
                      child: SingleChildScrollView(
                        scrollDirection: Axis.horizontal,
                        child: Row(
                          children: [
                            _buildAmountColumn(label: 'Expenses', amount: _totalExpense),
                            const SizedBox(width: 24),
                            _buildAmountColumn(label: 'Income', amount: _totalIncome),
                            const SizedBox(width: 24),
                            _buildAmountColumn(label: 'Balance', amount: _balance),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 8),
                
                Align(
                  alignment: Alignment.centerLeft,
                  child: Padding(
                    padding: const EdgeInsets.only(left: 16),
                    child: Text(
                      '$_selectedYear',
                      style: const TextStyle(
                        fontFamily: 'Poppins',
                        fontSize: 12,
                        fontWeight: FontWeight.bold,
                        color: Colors.white70,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
          
          Expanded(
            child: StreamBuilder<List<TransactionModel>>(
              key: ValueKey(_refreshKey),
              stream: _firestoreService.getTransactionsByMonth(
                _selectedYear,
                _months.indexOf(_selectedMonth) + 1,
              ),
              builder: (context, snapshot) {
                if (snapshot.connectionState == ConnectionState.waiting) {
                  return const Center(
                    child: CircularProgressIndicator(
                      color: Color(0xFF1976D2),
                    ),
                  );
                }

                if (snapshot.hasError) {
                  return Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        const Icon(Icons.error_outline, size: 64, color: Colors.red),
                        const SizedBox(height: 16),
                        Text(
                          'Error: ${snapshot.error}',
                          style: const TextStyle(color: Colors.red),
                        ),
                      ],
                    ),
                  );
                }

                if (!snapshot.hasData || snapshot.data!.isEmpty) {
                  return Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(
                          Icons.receipt_long,
                          size: 64,
                          color: Colors.grey.shade400,
                        ),
                        const SizedBox(height: 16),
                        Text(
                          'Belum ada transaksi',
                          style: TextStyle(
                            fontFamily: 'Poppins',
                            fontSize: 18,
                            fontWeight: FontWeight.w600,
                            color: Colors.grey.shade600,
                          ),
                        ),
                        const SizedBox(height: 8),
                        Text(
                          'Tap tombol + untuk menambah transaksi',
                          style: TextStyle(
                            fontFamily: 'Poppins',
                            fontSize: 14,
                            color: Colors.grey.shade500,
                          ),
                        ),
                      ],
                    ),
                  );
                }

                List<TransactionModel> transactions = snapshot.data!;
                
                Map<String, List<TransactionModel>> groupedTransactions = {};
                for (var transaction in transactions) {
                  String dateKey = DateFormat('EEEE dd MMM', 'id_ID').format(transaction.date);
                  if (!groupedTransactions.containsKey(dateKey)) {
                    groupedTransactions[dateKey] = [];
                  }
                  groupedTransactions[dateKey]!.add(transaction);
                }

                return ListView(
                  padding: const EdgeInsets.all(16),
                  children: [
                    const Text(
                      'Riwayat Transaksi',
                      style: TextStyle(
                        fontFamily: 'Poppins',
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                        color: Colors.black87,
                      ),
                    ),
                    const SizedBox(height: 16),
                    
                    ...groupedTransactions.entries.map((entry) {
                      return Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Padding(
                            padding: const EdgeInsets.only(top: 16, bottom: 8),
                            child: Text(
                              entry.key,
                              style: const TextStyle(
                                fontFamily: 'Poppins',
                                fontSize: 14,
                                fontWeight: FontWeight.w600,
                                color: Colors.black87,
                              ),
                            ),
                          ),
                          ...entry.value.map((transaction) {
                            String amountStr;
                            if (transaction.type == 'expense') {
                              amountStr = '-${_formatCurrency(transaction.amount)}';
                            } else if (transaction.type == 'income') {
                              amountStr = '+${_formatCurrency(transaction.amount)}';
                            } else {
                              amountStr = _formatCurrency(transaction.amount);
                            }

                            return TransactionListItem(
                              icon: transaction.icon,
                              color: transaction.color,
                              title: transaction.category,
                              amount: amountStr,
                              isExpense: transaction.type == 'expense',
                              date: DateFormat('MMM dd, yyyy').format(transaction.date),
                              transactionId: transaction.id,
                              note: transaction.note,
                              onRefresh: () {
                                _loadMonthlyData();
                              },
                            );
                          }).toList(),
                        ],
                      );
                    }).toList(),
                    
                    const SizedBox(height: 80),
                    
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        TextButton.icon(
                          onPressed: () {
                            setState(() {
                              int monthIndex = _months.indexOf(_selectedMonth);
                              if (monthIndex > 0) {
                                _selectedMonth = _months[monthIndex - 1];
                              } else {
                                _selectedMonth = _months[11];
                                _selectedYear--;
                              }
                            });
                            _loadMonthlyData();
                          },
                          icon: const Icon(Icons.arrow_back, size: 16),
                          label: Text(
                            _getPreviousMonthLabel(),
                            style: const TextStyle(
                              fontFamily: 'Poppins',
                              fontSize: 14,
                            ),
                          ),
                        ),
                        const SizedBox(width: 32),
                        TextButton(
                          onPressed: () {
                            setState(() {
                              int monthIndex = _months.indexOf(_selectedMonth);
                              if (monthIndex < 11) {
                                _selectedMonth = _months[monthIndex + 1];
                              } else {
                                _selectedMonth = _months[0];
                                _selectedYear++;
                              }
                            });
                            _loadMonthlyData();
                          },
                          child: Row(
                            children: [
                              Text(
                                _getNextMonthLabel(),
                                style: const TextStyle(
                                  fontFamily: 'Poppins',
                                  fontSize: 14,
                                ),
                              ),
                              const SizedBox(width: 4),
                              const Icon(Icons.arrow_forward, size: 16),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ],
                );
              },
            ),
          ),
        ],
      ),
      
      bottomNavigationBar: Container(
        decoration: BoxDecoration(
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.1),
              blurRadius: 10,
              offset: const Offset(0, -2),
            ),
          ],
        ),
        child: BottomNavigationBar(
          type: BottomNavigationBarType.fixed,
          backgroundColor: Colors.white,
          selectedItemColor: const Color(0xFF1565C0),
          unselectedItemColor: Colors.grey,
          selectedLabelStyle: const TextStyle(
            fontFamily: 'Poppins',
            fontSize: 12,
            fontWeight: FontWeight.w600,
          ),
          unselectedLabelStyle: const TextStyle(
            fontFamily: 'Poppins',
            fontSize: 12,
          ),
          currentIndex: _selectedIndex,
          onTap: _onItemTapped,
          items: const [
            BottomNavigationBarItem(
              icon: Icon(Icons.receipt_long),
              label: 'Records',
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.add_circle_outline, size: 32),
              label: 'Add',
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.pie_chart),
              label: 'Charts',
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.savings_outlined),
              label: 'Saving',
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.person_outline),
              label: 'Profile',
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildAmountColumn({required String label, required double amount}) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.end,
      children: [
        Text(
          label,
          style: TextStyle(
            fontFamily: 'Poppins',
            fontSize: 12,
            fontWeight: FontWeight.bold,
            color: Colors.white.withOpacity(0.8),
          ),
        ),
        Text(
          _formatCurrency(amount),
          style: const TextStyle(
            fontFamily: 'Poppins',
            fontSize: 24,
            fontWeight: FontWeight.bold,
            color: Colors.white,
          ),
        ),
      ],
    );
  }

>>>>>>> 884947f104c694fe19806702c095e033c19d2ae9:lib/home_page.dart
  String _getPreviousMonthLabel() {
    int monthIndex = _months.indexOf(_selectedMonth);
    if (monthIndex > 0) {
      return '${_months[monthIndex - 1]} $_selectedYear';
    } else {
      return 'Dec ${_selectedYear - 1}';
    }
  }

  String _getNextMonthLabel() {
    int monthIndex = _months.indexOf(_selectedMonth);
    if (monthIndex < 11) {
      return '${_months[monthIndex + 1]} $_selectedYear';
    } else {
      return 'Jan ${_selectedYear + 1}';
    }
  }
<<<<<<< HEAD:lib/presentation/pages/home_page.dart

  Widget _buildAmountColumn({
    required String label,
    required String amount,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.end,
      children: [
        Text(
          label,
          style: TextStyle(
            fontFamily: 'Poppins',
            fontSize: 12,
            fontWeight: FontWeight.bold,
            color: Colors.white.withOpacity(0.8),
          ),
        ),
        Text(
          amount,
          style: const TextStyle(
            fontFamily: 'Poppins',
            fontSize: 24,
            fontWeight: FontWeight.bold,
            color: Colors.white,
          ),
        ),
      ],
    );
  }

  Widget _buildDateHeader(String date) {
    return Padding(
      padding: const EdgeInsets.only(top: 16, bottom: 8),
      child: Text(
        date,
        style: const TextStyle(
          fontFamily: 'Poppins',
          fontSize: 14,
          fontWeight: FontWeight.w600,
          color: Colors.black87,
        ),
      ),
    );
  }

  Widget _buildTransactionItem({
    required IconData icon,
    required Color color,
    required String title,
    required String amount,
    required bool isExpense,
    bool isTransfer = false,
    String? date,
  }) {
    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => TransactionDetailPage(
              icon: icon,
              color: color,
              title: title,
              amount: amount,
              isExpense: isExpense,
              date: date ?? 'Sep 30, 2025',
            ),
          ),
        );
      },
      child: Container(
        margin: const EdgeInsets.only(bottom: 12),
        child: Row(
          children: [
            Container(
              width: 56,
              height: 56,
              decoration: BoxDecoration(
                color: color,
                shape: BoxShape.circle,
              ),
              child: Icon(
                icon,
                color: Colors.black87,
                size: 28,
              ),
            ),
            const SizedBox(width: 16),

            Expanded(
              child: Text(
                title,
                style: const TextStyle(
                  fontFamily: 'Poppins',
                  fontSize: 16,
                  fontWeight: FontWeight.w500,
                  color: Colors.black87,
                ),
              ),
            ),

            Text(
              amount,
              style: const TextStyle(
                fontFamily: 'Poppins',
                fontSize: 16,
                fontWeight: FontWeight.w600,
                color: Colors.black87,
              ),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Column(
        children: [
          // Header Section
          Container(
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [
                  Color(0xFF0D47A1),
                  Color(0xFF1565C0),
                ],
              ),
            ),
            padding: const EdgeInsets.all(20),
            child: Column(
              children: [
                // Title and Calendar Icon
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Spacer(),
                    const Text(
                      'Teman Finansial',
                      style: TextStyle(
                        fontFamily: 'Poppins',
                        fontSize: 20,
                        fontWeight: FontWeight.w600,
                        color: Colors.white,
                      ),
                    ),
                    const Spacer(),
                    GestureDetector(
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => const CalendarPage(),
                          ),
                        );
                      },
                      child: Container(
                        padding: const EdgeInsets.all(8),
                        decoration: BoxDecoration(
                          color: Colors.white.withOpacity(0.2),
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: const Icon(
                          Icons.calendar_today,
                          color: Colors.white,
                          size: 20,
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 24),

                // Month Selector and Amount Info
                Row(
                  children: [
                    // Month Dropdown - CLICKABLE
                    GestureDetector(
                      onTap: _showMonthPicker,
                      child: Container(
                        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                        decoration: BoxDecoration(
                          color: Colors.white.withOpacity(0.2),
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Row(
                          children: [
                            Text(
                              _selectedMonth,
                              style: const TextStyle(
                                fontFamily: 'Poppins',
                                fontSize: 18,
                                fontWeight: FontWeight.w600,
                                color: Colors.white,
                              ),
                            ),
                            const SizedBox(width: 8),
                            const Icon(
                              Icons.keyboard_arrow_down,
                              color: Colors.white,
                              size: 20,
                            ),
                          ],
                        ),
                      ),
                    ),
                    const SizedBox(width: 16),

                    // Scrollable Amount Info
                    Expanded(
                      child: SingleChildScrollView(
                        scrollDirection: Axis.horizontal,
                        child: Row(
                          children: [
                            // Expenses Column
                            _buildAmountColumn(
                              label: 'Expenses',
                              amount: '695,000',
                            ),
                            const SizedBox(width: 24),

                            // Income Column
                            _buildAmountColumn(
                              label: 'Income',
                              amount: '5,350,000',
                            ),
                            const SizedBox(width: 24),

                            // Balance Column
                            _buildAmountColumn(
                              label: 'Balance',
                              amount: '4,655,000',
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 8),

                // Year Label
                Align(
                  alignment: Alignment.centerLeft,
                  child: Padding(
                    padding: const EdgeInsets.only(left: 16),
                    child: Text(
                      '$_selectedYear',
                      style: const TextStyle(
                        fontFamily: 'Poppins',
                        fontSize: 12,
                        fontWeight: FontWeight.bold,
                        color: Colors.white70,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),

          // Transaction List
          Expanded(
            child: ListView(
              padding: const EdgeInsets.all(16),
              children: [
                const Text(
                  'Riwayat Transaksi',
                  style: TextStyle(
                    fontFamily: 'Poppins',
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    color: Colors.black87,
                  ),
                ),
                const SizedBox(height: 16),

                // Transaksi dummy
                _buildDateHeader('Selasa 30 Sep'),
                _buildTransactionItem(
                  icon: Icons.school,
                  color: const Color(0xFFFFF59D),
                  title: 'Education',
                  amount: '-250,000',
                  isExpense: true,
                  date: 'Sep 30, 2025',
                ),
                _buildTransactionItem(
                  icon: Icons.monetization_on,
                  color: const Color(0xFFB39DDB),
                  title: 'Bonus',
                  amount: '750,000',
                  isExpense: false,
                  date: 'Sep 30, 2025',
                ),

                _buildDateHeader('Senin 29 Sep'),
                _buildTransactionItem(
                  icon: Icons.directions_bus,
                  color: const Color(0xFFA5D6A7),
                  title: 'Transportation',
                  amount: '-25,000',
                  isExpense: true,
                  date: 'Sep 29, 2025',
                ),
                _buildTransactionItem(
                  icon: Icons.cake,
                  color: const Color(0xFFCE93D8),
                  title: 'Snacks',
                  amount: '-20,000',
                  isExpense: true,
                  date: 'Sep 29, 2025',
                ),

                _buildDateHeader('Kamis 25 Sep'),
                _buildTransactionItem(
                  icon: Icons.directions_run,
                  color: const Color(0xFFA5D6A7),
                  title: 'Sports',
                  amount: '-100,000',
                  isExpense: true,
                  date: 'Sep 25, 2025',
                ),
                _buildTransactionItem(
                  icon: Icons.shopping_cart,
                  color: const Color(0xFFFFCC80),
                  title: 'Shopping',
                  amount: '-200,000',
                  isExpense: true,
                  date: 'Sep 25, 2025',
                ),
                _buildTransactionItem(
                  icon: Icons.sync_alt,
                  color: const Color(0xFFB0BEC5),
                  title: 'Mandiri → GoPay',
                  amount: '25,000 → 25,000',
                  isExpense: false,
                  isTransfer: true,
                  date: 'Sep 25, 2025',
                ),

                _buildDateHeader('Senin 29 Sep'),
                _buildTransactionItem(
                  icon: Icons.restaurant,
                  color: const Color(0xFFB3E5FC),
                  title: 'Food',
                  amount: '15,000',
                  isExpense: true,
                  date: 'Sep 29, 2025',
                ),
                _buildTransactionItem(
                  icon: Icons.cake,
                  color: const Color(0xFFCE93D8),
                  title: 'Snacks',
                  amount: '10,000',
                  isExpense: true,
                  date: 'Sep 29, 2025',
                ),

                _buildDateHeader('Minggu 29 Sep'),
                _buildTransactionItem(
                  icon: Icons.restaurant,
                  color: const Color(0xFFB3E5FC),
                  title: 'Food',
                  amount: '15,000',
                  isExpense: true,
                  date: 'Sep 29, 2025',
                ),
                _buildTransactionItem(
                  icon: Icons.cake,
                  color: const Color(0xFFCE93D8),
                  title: 'Snacks',
                  amount: '10,000',
                  isExpense: true,
                  date: 'Sep 29, 2025',
                ),

                const SizedBox(height: 80),

                // Month Navigation
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    TextButton.icon(
                      onPressed: () {
                        setState(() {
                          int monthIndex = _months.indexOf(_selectedMonth);
                          if (monthIndex > 0) {
                            _selectedMonth = _months[monthIndex - 1];
                          } else {
                            _selectedMonth = _months[11];
                            _selectedYear--;
                          }
                        });
                      },
                      icon: const Icon(Icons.arrow_back, size: 16),
                      label: Text(
                        _getPreviousMonthLabel(),
                        style: const TextStyle(
                          fontFamily: 'Poppins',
                          fontSize: 14,
                        ),
                      ),
                    ),
                    const SizedBox(width: 32),
                    TextButton(
                      onPressed: () {
                        setState(() {
                          int monthIndex = _months.indexOf(_selectedMonth);
                          if (monthIndex < 11) {
                            _selectedMonth = _months[monthIndex + 1];
                          } else {
                            _selectedMonth = _months[0];
                            _selectedYear++;
                          }
                        });
                      },
                      child: Row(
                        children: [
                          Text(
                            _getNextMonthLabel(),
                            style: const TextStyle(
                              fontFamily: 'Poppins',
                              fontSize: 14,
                            ),
                          ),
                          const SizedBox(width: 4),
                          const Icon(Icons.arrow_forward, size: 16),
                        ],
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
=======
>>>>>>> 884947f104c694fe19806702c095e033c19d2ae9:lib/home_page.dart
}