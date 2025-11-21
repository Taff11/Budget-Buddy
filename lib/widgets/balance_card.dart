import 'package:flutter/material.dart';

class BalanceCard extends StatelessWidget {
  final double balance;
  final double dailyGoal;
  final double totalIncome;
  final double totalExpenses;
  final int todayTransactions;
  final double schoolFeesSaved;
  final double generalSavings;

  const BalanceCard({
    Key? key,
    required this.balance,
    required this.dailyGoal,
    required this.totalIncome,
    required this.totalExpenses,
    required this.todayTransactions,
    required this.schoolFeesSaved,
    required this.generalSavings,
  }) : super(key: key);

  Color getBalanceColor() {
    if (balance >= dailyGoal) return Color(0xFF6B46C1); // Purple
    if (balance > 0) return Color(0xFF2C5AA0); // Dark Blue
    return Color(0xFFE53E3E); // Red for negative
  }

  double getGoalProgress() {
    if (dailyGoal == 0) return 0;
    return (balance / dailyGoal).clamp(0.0, 1.0);
  }

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 4,
      margin: EdgeInsets.all(16),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: Padding(
        padding: EdgeInsets.all(20),
        child: Column(
          children: [
            // Main Balance
            Text(
              "Today's Balance",
              style: TextStyle(
                fontSize: 16,
                color: Colors.grey.shade600,
                fontWeight: FontWeight.w500,
              ),
            ),
            SizedBox(height: 8),
            Text(
              'Ksh${balance.toStringAsFixed(0)}',
              style: TextStyle(
                fontSize: 36,
                fontWeight: FontWeight.bold,
                color: getBalanceColor(),
              ),
            ),
            SizedBox(height: 16),
            
            // Daily Goal Progress
            Row(
              children: [
                Expanded(
                  child: LinearProgressIndicator(
                    value: getGoalProgress(),
                    backgroundColor: Colors.grey.shade300,
                    color: getBalanceColor(),
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
                SizedBox(width: 12),
                Text(
                  'Ksh${dailyGoal.toStringAsFixed(0)} goal',
                  style: TextStyle(
                    fontSize: 14,
                    color: Colors.grey.shade600,
                  ),
                ),
              ],
            ),
            SizedBox(height: 20),
            
            // Live Statistics - Row 1
            Container(
              padding: EdgeInsets.symmetric(horizontal: 4),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  // Income Stat
                  _buildStatItem(
                    icon: '📈',
                    label: 'Income',
                    value: 'Ksh${totalIncome.toStringAsFixed(0)}',
                    color: Color(0xFF2C5AA0), // Dark Blue
                  ),
                  
                  // Expense Stat
                  _buildStatItem(
                    icon: '📉',
                    label: 'Expenses',
                    value: 'Ksh${totalExpenses.toStringAsFixed(0)}',
                    color: Color(0xFF6B46C1), // Purple
                  ),
                  
                  // Today's Count
                  _buildStatItem(
                    icon: '🕒',
                    label: 'Today',
                    value: '$todayTransactions',
                    color: Color(0xFF2C5AA0), // Dark Blue
                  ),
                ],
              ),
            ),
            SizedBox(height: 16),
            
            // Savings Statistics - Row 2
            Container(
              padding: EdgeInsets.symmetric(horizontal: 4),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  // School Fees
                  _buildStatItem(
                    icon: '🎓',
                    label: 'School Fees',
                    value: 'Ksh${schoolFeesSaved.toStringAsFixed(0)}',
                    color: Color(0xFF6B46C1), // Purple
                  ),
                  
                  // General Savings
                  _buildStatItem(
                    icon: '💰',
                    label: 'Savings',
                    value: 'Ksh${generalSavings.toStringAsFixed(0)}',
                    color: Color(0xFF2C5AA0), // Dark Blue
                  ),
                  
                  // Total Saved
                  _buildStatItem(
                    icon: '🏦',
                    label: 'Total Saved',
                    value: 'Ksh${(schoolFeesSaved + generalSavings).toStringAsFixed(0)}',
                    color: Color(0xFF2C5AA0), // Dark Blue
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildStatItem({
    required String icon,
    required String label,
    required String value,
    required Color color,
  }) {
    return Column(
      children: [
        Text(
          icon,
          style: TextStyle(fontSize: 18),
        ),
        SizedBox(height: 4),
        Text(
          label,
          style: TextStyle(
            fontSize: 11,
            color: Colors.grey.shade600,
            fontWeight: FontWeight.w500,
          ),
        ),
        SizedBox(height: 2),
        Text(
          value,
          style: TextStyle(
            fontSize: 12,
            fontWeight: FontWeight.bold,
            color: color,
          ),
        ),
      ],
    );
  }
}