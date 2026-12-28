import 'package:flutter/material.dart';
import '../../model/actual_expense.dart';

class TransactionTile extends StatelessWidget {
  final ActualExpense expense;
  const TransactionTile({super.key, required this.expense});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.only(bottom: 10),

      decoration: BoxDecoration(
        color: Colors.white,
        border: Border.all(color: Colors.grey.shade300),
        borderRadius: BorderRadius.circular(8),
      ),

      child: ListTile(
        leading: Icon(
          Icons.receipt_long,
          color: Colors.black,
        ),
        title: Text(
          expense.category.name,
          style: TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w500,
          ),
        ),
        trailing: Text(
          "\$${expense.amount.toStringAsFixed(2)}",
          style: TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
    );
  }
}