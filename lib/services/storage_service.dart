import '../models/transaction.dart';
class StorageService {
  static List<Map<String, dynamic>> _transactions = [];

  static Future<void> saveTransactions(List<dynamic> transactions) async {
    _transactions = transactions.map((t) => {
      'amount': t.amount,
      'description': t.description,
      'date': t.date.toIso8601String(),
      'isIncome': t.isIncome,
      'category': t.category,
    }).toList();
  }

  static Future<List<dynamic>> loadTransactions() async {
    // Convert back to Transaction objects
    return _transactions.map((map) => Transaction(
      amount: map['amount'],
      description: map['description'],
      date: DateTime.parse(map['date']),
      isIncome: map['isIncome'],
      category: map['category'],
    )).toList();
  }
}