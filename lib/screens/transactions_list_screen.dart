/// Displays all transactions from SQLite using ListView.builder.
import 'package:flutter/material.dart';
import '../db/db_helper.dart';
import '../models/transaction_model.dart';
import '../widgets/transaction_tile.dart';
import 'add_transaction_screen.dart';

class TransactionsListScreen extends StatefulWidget {
  const TransactionsListScreen({super.key});

  @override
  State<TransactionsListScreen> createState() => _TransactionsListScreenState();
}

class _TransactionsListScreenState extends State<TransactionsListScreen> {
  List<BudgetTransaction> _items = [];

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    final db = DBHelper.instance;
    final items = await db.getAll();
    setState(() => _items = items);
  }

  Future<void> _delete(int id) async {
    await DBHelper.instance.delete(id);
    await _load();
  }

  Future<void> _edit(BudgetTransaction tx) async {
    await Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => AddTransactionScreen(existing: tx)),
    );
    await _load();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Transactions')),
      body: _items.isEmpty
          ? const Center(child: Text('No transactions yet.'))
          : ListView.builder(
              itemCount: _items.length,
              itemBuilder: (_, i) {
                final tx = _items[i];
                return TransactionTile(
                  tx: tx,
                  onEdit: () => _edit(tx),
                  onDelete: () => _delete(tx.id!),
                );
              },
            ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () async {
          await Navigator.pushNamed(context, '/add');
          await _load();
        },
        icon: const Icon(Icons.add),
        label: const Text('Add'),
      ),
    );
  }
}
