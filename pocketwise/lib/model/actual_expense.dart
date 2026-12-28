import './category.dart';

class ActualExpense {
  final String id;
  final double amount;
  final DateTime date;
  final Category category;

  ActualExpense({
    required this.id,
    required this.amount,
    required this.date,
    required this.category,
  });
}
