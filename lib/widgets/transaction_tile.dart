/// Simple ListTile for a transaction with color by type and edit/delete icons.
import 'package:flutter/material.dart';
import '../models/transaction_model.dart';

class TransactionTile extends StatelessWidget {
  final BudgetTransaction tx;
  final VoidCallback onEdit;
  final VoidCallback onDelete;

  const TransactionTile({
    super.key,
    required this.tx,
    required this.onEdit,
    required this.onDelete,
  });

  @override
  Widget build(BuildContext context) {
    final isIncome = tx.type == 'Income';
    return Card(
      child: ListTile(
        leading: Icon(isIncome ? Icons.arrow_downward : Icons.arrow_upward,
            color: isIncome ? Colors.green : Colors.red),
        title: Text(tx.title),
        subtitle: Text('${tx.category} • ${tx.date.toLocal().toString().split(" ").first}'),
        trailing: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text('\$${tx.amount.toStringAsFixed(2)}',
                style: TextStyle(color: isIncome ? Colors.green : Colors.red)),
            const SizedBox(width: 8),
            IconButton(icon: const Icon(Icons.edit), onPressed: onEdit),
            IconButton(icon: const Icon(Icons.delete), onPressed: onDelete),
          ],
        ),
      ),
    );
  }
}
