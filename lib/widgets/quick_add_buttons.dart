import 'package:flutter/material.dart';

class QuickAddButtons extends StatelessWidget {
  final Function(Map<String, dynamic>) onQuickAdd;

  final List<Map<String, dynamic>> quickPresets = [
    // Expenses
    {"amount": 50, "label": "🚌 Transport", "isIncome": false, "category": "Transport"},
    {"amount": 100, "label": "🍛 Food", "isIncome": false, "category": "Food"},
    {"amount": 200, "label": "🛍️ General Shop", "isIncome": false, "category": "Shopping"},
    {"amount": 500, "label": "📚 School Items", "isIncome": false, "category": "Education"},
    
    // Income
    {"amount": 500, "label": "💼 M-Pesa", "isIncome": true, "category": "Mobile Money"},
    {"amount": 1000, "label": "🏪 Small Business", "isIncome": true, "category": "Business"},
    {"amount": 2000, "label": "🏢 Daily Wages", "isIncome": true, "category": "Wages"},
    
    // Savings
    {"amount": 200, "label": "🎓 School Fees", "isIncome": false, "category": "School Savings", "isSavings": true},
    {"amount": 300, "label": "💰 General Save", "isIncome": false, "category": "General Savings", "isSavings": true},
  ];

  QuickAddButtons({Key? key, required this.onQuickAdd}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      child: Wrap(
        spacing: 8,
        runSpacing: 8,
        alignment: WrapAlignment.center,
        children: quickPresets.map((preset) {
          return ElevatedButton(
            onPressed: () => onQuickAdd(preset),
            style: ElevatedButton.styleFrom(
              backgroundColor: preset["isSavings"] == true 
                ? Color(0xFF2C5AA0) // Dark Blue for savings
                : (preset["isIncome"] ? Color(0xFF2C5AA0) : Color(0xFF6B46C1)),
              foregroundColor: Colors.white,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(20),
              ),
              padding: EdgeInsets.symmetric(horizontal: 16, vertical: 12),
            ),
            child: Text(
              preset["label"],
              style: TextStyle(fontSize: 14, fontWeight: FontWeight.w500),
            ),
          );
        }).toList(),
      ),
    );
  }
}