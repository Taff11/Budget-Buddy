import 'package:flutter/material.dart';
import '../models/transaction.dart';

class TransactionList extends StatelessWidget {
  final List<Transaction> transactions;
  final Function(Transaction) onDelete;

  const TransactionList({
    Key? key,
    required this.transactions,
    required this.onDelete,
  }) : super(key: key);

  String _formatTime(DateTime date) {
    return '${date.hour}:${date.minute.toString().padLeft(2, '0')}';
  }

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: transactions.isEmpty
          ? Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(
                    Icons.receipt_long,
                    size: 64,
                    color: Colors.grey.shade300,
                  ),
                  SizedBox(height: 16),
                  Text(
                    "No transactions yet",
                    style: TextStyle(
                      fontSize: 18,
                      color: Colors.grey.shade500,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  SizedBox(height: 8),
                  Text(
                    "Tap buttons to add income/expense!",
                    style: TextStyle(
                      color: Colors.grey.shade400,
                    ),
                  ),
                ],
              ),
            )
          : ListView.builder(
              itemCount: transactions.length,
              itemBuilder: (context, index) {
                final transaction = transactions.reversed.toList()[index];
                return Dismissible(
                  key: Key(transaction.date.millisecondsSinceEpoch.toString()),
                  background: Container(
                    color: Colors.red,
                    alignment: Alignment.centerRight,
                    padding: EdgeInsets.only(right: 20),
                    child: Icon(Icons.delete, color: Colors.white),
                  ),
                  direction: DismissDirection.endToStart,
                  onDismissed: (direction) => onDelete(transaction),
                  child: Card(
                    margin: EdgeInsets.symmetric(horizontal: 16, vertical: 4),
                    elevation: 1,
                    child: ListTile(
                      leading: CircleAvatar(
                        backgroundColor: transaction.isIncome
                            ? Color(0xFF2C5AA0).withAlpha(40) // Dark Blue
                            : Color(0xFF6B46C1).withAlpha(40), // Purple
                        child: Icon(
                          transaction.isIncome ? Icons.arrow_upward : Icons.arrow_downward,
                          color: transaction.isIncome ? Color(0xFF2C5AA0) : Color(0xFF6B46C1),
                          size: 20,
                        ),
                      ),
                      title: Text(
                        transaction.description,
                        style: TextStyle(
                          fontWeight: FontWeight.w500,
                          fontSize: 16,
                        ),
                      ),
                      subtitle: Text(
                        '${transaction.category} • ${_formatTime(transaction.date)}',
                        style: TextStyle(fontSize: 12),
                      ),
                      trailing: Text(
                        '${transaction.isIncome ? '+' : '-'}Ksh${transaction.amount.toInt()}',
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                          color: transaction.isIncome ? Color(0xFF2C5AA0) : Color(0xFF6B46C1),
                        ),
                      ),
                    ),
                  ),
                );
              },
            ),
    );
  }
}