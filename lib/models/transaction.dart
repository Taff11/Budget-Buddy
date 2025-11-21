class Transaction {
  final double amount;
  final String description;
  final DateTime date;
  final bool isIncome;
  final String category;

  Transaction({
    required this.amount,
    required this.description,
    required this.date,
    required this.isIncome,
    required this.category,
  });

  Map<String, dynamic> toMap() {
    return {
      'amount': amount,
      'description': description,
      'date': date.toIso8601String(),
      'isIncome': isIncome,
      'category': category,
    };
  }

  factory Transaction.fromMap(Map<String, dynamic> map) {
    return Transaction(
      amount: map['amount'],
      description: map['description'],
      date: DateTime.parse(map['date']),
      isIncome: map['isIncome'],
      category: map['category'],
    );
  }
}