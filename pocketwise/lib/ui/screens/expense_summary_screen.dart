import 'package:flutter/material.dart';

import '../../service/budget_service.dart';
import '../widgets/transaction_tile.dart';

class ExpenseSummaryScreen extends StatelessWidget {
  final BudgetService budgetService;
  const ExpenseSummaryScreen({super.key, required this.budgetService});

  static const List<String> months = [
    'January',
    'February',
    'March',
    'April',
    'May',
    'June',
    'July',
    'August',
    'September',
    'October',
    'November',
    'December',
  ];

  @override
  Widget build(BuildContext context) {
    final plan = budgetService.currentPlan!;
    final expenses = plan.expenses.reversed.toList();

    if (expenses.isEmpty) {
      return Center(
        child: Text(
          "No expenses recorded yet.",
          style: TextStyle(color: Colors.grey),
        ),
      );
    }

    return ListView.builder(
      padding: EdgeInsets.all(20),
      itemCount: expenses.length,
      itemBuilder: (context, index) {
        final expense = expenses[index];
        final showDate =
            index == 0 || expense.date != expenses[index - 1].date;

        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            if(showDate)
              Padding(
                padding: EdgeInsets.only(top: 10, bottom: 12,),
                child: Text(
                  "${months[expense.date.month -1]} ${expense.date.day}",
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),

            TransactionTile(expense: expense),
          ],
        );
      },
    );
  }
}
