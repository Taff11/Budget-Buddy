import 'package:flutter/material.dart';
import '../models/transaction.dart';
import '../services/storage_service.dart';
import '../widgets/balance_card.dart';
import '../widgets/quick_add_buttons.dart';
import '../widgets/transaction_list.dart';

class HomeScreen extends StatefulWidget {
  @override
  _HomeScreenState createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  List<Transaction> transactions = [];
  double balance = 0.0;
  double dailyGoal = 2000.0;
  double schoolFeesSaved = 0.0;
  double generalSavings = 0.0;

  @override
  void initState() {
    super.initState();
    _loadTransactions();
  }

  void _loadTransactions() async {
    final loadedTransactions = await StorageService.loadTransactions();
    setState(() {
      transactions = loadedTransactions.cast<Transaction>();
    });
    _calculateBalance();
  }

  void _calculateBalance() {
    double total = 0;
    for (var transaction in transactions) {
      if (transaction.isIncome) {
        total += transaction.amount;
      } else {
        total -= transaction.amount;
      }
    }
    setState(() {
      balance = total;
    });
  }

  double _calculateTotalIncome() {
    double total = 0;
    for (var transaction in transactions) {
      if (transaction.isIncome) {
        total += transaction.amount;
      }
    }
    return total;
  }

  double _calculateTotalExpenses() {
    double total = 0;
    for (var transaction in transactions) {
      if (!transaction.isIncome) {
        total += transaction.amount;
      }
    }
    return total;
  }

  int _calculateTodayTransactionsCount() {
    final today = DateTime.now();
    return transactions.where((transaction) {
      return transaction.date.year == today.year &&
             transaction.date.month == today.month &&
             transaction.date.day == today.day;
    }).length;
  }

  void _addToSchoolFees(double amount) {
    setState(() {
      schoolFeesSaved += amount;
    });
  }

  void _addToGeneralSavings(double amount) {
    setState(() {
      generalSavings += amount;
    });
  }

  void _deleteTransaction(Transaction transaction) {
    setState(() {
      transactions.remove(transaction);
    });
    _calculateBalance();
    StorageService.saveTransactions(transactions);
  }

  void _resetSavings(String type) {
    setState(() {
      if (type == 'school') {
        schoolFeesSaved = 0.0;
      } else if (type == 'general') {
        generalSavings = 0.0;
      } else if (type == 'all') {
        schoolFeesSaved = 0.0;
        generalSavings = 0.0;
      }
    });
  }

  void _quickAddTransaction(Map<String, dynamic> preset) {
    // Check if this is a savings transaction
    bool isSavings = preset["isSavings"] == true;
    
    if (isSavings) {
      // Handle savings separately
      if (preset["category"] == "School Savings") {
        _addToSchoolFees(preset["amount"].toDouble());
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Added Ksh${preset["amount"]} to School Fees'),
            backgroundColor: Color(0xFF6B46C1), // Purple
            duration: Duration(seconds: 2),
          ),
        );
      } else if (preset["category"] == "General Savings") {
        _addToGeneralSavings(preset["amount"].toDouble());
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Added Ksh${preset["amount"]} to General Savings'),
            backgroundColor: Color(0xFF2C5AA0), // Dark Blue
            duration: Duration(seconds: 2),
          ),
        );
      }
      return;
    }

    // Regular transaction
    final transaction = Transaction(
      amount: preset["amount"].toDouble(),
      description: preset["label"],
      date: DateTime.now(),
      isIncome: preset["isIncome"],
      category: preset["category"],
    );

    setState(() {
      transactions.add(transaction);
    });
    _calculateBalance();
    StorageService.saveTransactions(transactions);
    
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Added ${preset["label"]}'),
        backgroundColor: preset["isIncome"] ? Color(0xFF2C5AA0) : Color(0xFF6B46C1),
        duration: Duration(seconds: 1),
      ),
    );
  }

  void _showResetSavingsDialog() {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: Text("Reset Savings"),
          content: Text("Which savings would you like to reset?"),
          actions: [
            TextButton(
              onPressed: () {
                _resetSavings('school');
                Navigator.of(context).pop();
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text('School Fees reset to zero'),
                    backgroundColor: Color(0xFF6B46C1),
                  ),
                );
              },
              child: Text("School Fees", style: TextStyle(color: Color(0xFF6B46C1))),
            ),
            TextButton(
              onPressed: () {
                _resetSavings('general');
                Navigator.of(context).pop();
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text('General Savings reset to zero'),
                    backgroundColor: Color(0xFF2C5AA0),
                  ),
                );
              },
              child: Text("General Savings", style: TextStyle(color: Color(0xFF2C5AA0))),
            ),
            TextButton(
              onPressed: () {
                _resetSavings('all');
                Navigator.of(context).pop();
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text('All savings reset to zero'),
                    backgroundColor: Colors.grey,
                  ),
                );
              },
              child: Text("Reset All", style: TextStyle(color: Colors.grey)),
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey.shade50,
      appBar: AppBar(
        title: Text(
          '💰 Budget Buddy',
          style: TextStyle(
            fontWeight: FontWeight.bold,
            fontSize: 20,
          ),
        ),
        backgroundColor: Color(0xFF2C5AA0), // Dark Blue
        elevation: 0,
        centerTitle: true,
        actions: [
          IconButton(
            icon: Icon(Icons.restart_alt, color: Colors.white),
            onPressed: _showResetSavingsDialog,
            tooltip: 'Reset Savings',
          ),
        ],
      ),
      body: Column(
        children: [
          BalanceCard(
            balance: balance,
            dailyGoal: dailyGoal,
            totalIncome: _calculateTotalIncome(),
            totalExpenses: _calculateTotalExpenses(),
            todayTransactions: _calculateTodayTransactionsCount(),
            schoolFeesSaved: schoolFeesSaved,
            generalSavings: generalSavings,
          ),
          SizedBox(height: 8),
          Text(
            "Quick Add →",
            style: TextStyle(
              fontWeight: FontWeight.w600,
              color: Colors.grey.shade600,
              fontSize: 16,
            ),
          ),
          QuickAddButtons(onQuickAdd: _quickAddTransaction),
          Padding(
            padding: EdgeInsets.all(16),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  "Recent Transactions",
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: Colors.grey.shade800,
                  ),
                ),
                if (transactions.isNotEmpty)
                  TextButton(
                    onPressed: () {
                      setState(() {
                        transactions.clear();
                      });
                      _calculateBalance();
                      StorageService.saveTransactions(transactions);
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          content: Text('All transactions cleared'),
                          backgroundColor: Color(0xFF6B46C1),
                        ),
                      );
                    },
                    child: Text(
                      "Clear All",
                      style: TextStyle(
                        color: Color(0xFF6B46C1),
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
              ],
            ),
          ),
          TransactionList(
            transactions: transactions,
            onDelete: _deleteTransaction,
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          _quickAddTransaction({
            "amount": 750,
            "label": "Custom Transaction",
            "isIncome": false,
            "category": "Other"
          });
        },
        child: Icon(Icons.add, size: 28),
        backgroundColor: Color(0xFF2C5AA0), // Dark Blue
        foregroundColor: Colors.white,
      ),
    );
  }
}