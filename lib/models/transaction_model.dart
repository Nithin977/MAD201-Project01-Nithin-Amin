/// Model representing a single transaction row.
class BudgetTransaction {
  final int? id;
  final String title;
  final double amount;
  final String type; // "Income" or "Expense"
  final String category;
  final DateTime date;

  BudgetTransaction({
    this.id,
    required this.title,
    required this.amount,
    required this.type,
    required this.category,
    required this.date,
  });

  Map<String, dynamic> toMap() => {
        'id': id,
        'title': title,
        'amount': amount,
        'type': type,
        'category': category,
        'date': date.toIso8601String(),
      };

  factory BudgetTransaction.fromMap(Map<String, dynamic> map) => BudgetTransaction(
        id: map['id'] as int?,
        title: map['title'] as String,
        amount: (map['amount'] as num).toDouble(),
        type: map['type'] as String,
        category: map['category'] as String,
        date: DateTime.parse(map['date'] as String),
      );
}
