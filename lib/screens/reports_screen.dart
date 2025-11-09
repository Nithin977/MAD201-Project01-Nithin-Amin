/// Reports & Summary: shows totals by category and month for Income and Expense.
import 'package:flutter/material.dart';
import '../db/db_helper.dart';

class ReportsScreen extends StatefulWidget {
  const ReportsScreen({super.key});

  @override
  State<ReportsScreen> createState() => _ReportsScreenState();
}

class _ReportsScreenState extends State<ReportsScreen> {
  Map<String, double> incomeByCat = {};
  Map<String, double> expenseByCat = {};
  Map<String, double> incomeByMonth = {};
  Map<String, double> expenseByMonth = {};

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    final db = DBHelper.instance;
    final iCat = await db.getTotalsByCategory('Income');
    final eCat = await db.getTotalsByCategory('Expense');
    final iMonth = await db.getMonthlyTotals('Income');
    final eMonth = await db.getMonthlyTotals('Expense');
    setState(() {
      incomeByCat = iCat;
      expenseByCat = eCat;
      incomeByMonth = iMonth;
      expenseByMonth = eMonth;
    });
  }

  Widget _buildSection(String title, Map<String, double> data) {
    if (data.isEmpty) return const Text('No data');
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: data.entries.map((e) => ListTile(
        title: Text(e.key),
        trailing: Text('\$${e.value.toStringAsFixed(2)}'),
      )).toList(),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Reports & Summary')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: ListView(
          children: [
            const Text('Totals by Category (Income)'),
            const SizedBox(height: 8),
            Card(child: Padding(padding: const EdgeInsets.all(8), child: _buildSection('Income by Category', incomeByCat))),
            const SizedBox(height: 12),
            const Text('Totals by Category (Expense)'),
            const SizedBox(height: 8),
            Card(child: Padding(padding: const EdgeInsets.all(8), child: _buildSection('Expense by Category', expenseByCat))),
            const SizedBox(height: 12),
            const Text('Totals by Month (Income)'),
            const SizedBox(height: 8),
            Card(child: Padding(padding: const EdgeInsets.all(8), child: _buildSection('Income by Month', incomeByMonth))),
            const SizedBox(height: 12),
            const Text('Totals by Month (Expense)'),
            const SizedBox(height: 8),
            Card(child: Padding(padding: const EdgeInsets.all(8), child: _buildSection('Expense by Month', expenseByMonth))),
          ],
        ),
      ),
    );
  }
}
