/// Home dashboard showing total income, total expense and balance.
/// Provides navigation buttons to Add, View Transactions, Reports and Settings.
import 'package:flutter/material.dart';
import '../db/db_helper.dart';

class HomeScreen extends StatefulWidget {
  final Future<void> Function(bool isDark) onThemeChange;
  const HomeScreen({super.key, required this.onThemeChange});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  double totalIncome = 0.0;
  double totalExpense = 0.0;

  @override
  void initState() {
    super.initState();
    _loadTotals();
  }

  Future<void> _loadTotals() async {
    final db = DBHelper.instance;
    final income = await db.getTotalByType('Income');
    final expense = await db.getTotalByType('Expense');
    setState(() {
      totalIncome = income;
      totalExpense = expense;
    });
  }

  @override
  Widget build(BuildContext context) {
    final balance = totalIncome - totalExpense;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Home'),
        actions: [
          IconButton(
            tooltip: 'Settings',
            onPressed: () => Navigator.pushNamed(context, '/settings')
                .then((_) => _loadTotals()),
            icon: const Icon(Icons.settings),
          )
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            Row(
              children: [
                Expanded(
                  child: Card(
                    child: Padding(
                      padding: const EdgeInsets.all(16),
                      child: Column(
                        children: [
                          const Text('Total Income'),
                          const SizedBox(height: 8),
                          Text('\$${totalIncome.toStringAsFixed(2)}',
                              style: const TextStyle(fontSize: 18)),
                        ],
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Card(
                    child: Padding(
                      padding: const EdgeInsets.all(16),
                      child: Column(
                        children: [
                          const Text('Total Expense'),
                          const SizedBox(height: 8),
                          Text('\$${totalExpense.toStringAsFixed(2)}',
                              style: const TextStyle(fontSize: 18)),
                        ],
                      ),
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  children: [
                    const Text('Current Balance'),
                    const SizedBox(height: 8),
                    Text('\$${balance.toStringAsFixed(2)}',
                        style: TextStyle(
                          fontSize: 22,
                          color: balance >= 0 ? Colors.green : Colors.red,
                        )),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 24),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                ElevatedButton.icon(
                  onPressed: () => Navigator.pushNamed(context, '/add')
                      .then((_) => _loadTotals()),
                  icon: const Icon(Icons.add),
                  label: const Text('Add'),
                ),
                ElevatedButton.icon(
                  onPressed: () => Navigator.pushNamed(context, '/list')
                      .then((_) => _loadTotals()),
                  icon: const Icon(Icons.list),
                  label: const Text('Transactions'),
                ),
                ElevatedButton.icon(
                  onPressed: () => Navigator.pushNamed(context, '/reports'),
                  icon: const Icon(Icons.summarize),
                  label: const Text('Reports'),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
