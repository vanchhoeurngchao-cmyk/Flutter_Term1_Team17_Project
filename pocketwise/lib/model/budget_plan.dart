import './plan_period.dart';
import './actual_expense.dart';

class BudgetPlan {
  final String id;
  final String name;
  final PlanPeriod period;
  final DateTime startDate;
  final DateTime endDate;
  final double income;

  final List<ActualExpense> expenses = [];

  final Map<String, double> categoryLimits = {};

  BudgetPlan({
    required this.id,
    required this.name,
    required this.period,
    required this.startDate,
    required this.income,
  }) : endDate = period.calculateEndDate(startDate);

  void addExpense(ActualExpense expense) {
    expenses.add(expense);
  }

  void setCategoryLimit(String categoryName, double limit) {
    categoryLimits[categoryName] = limit;
  }

  double get totalExpense =>
      expenses.fold(0.0, (sum, item) => sum + item.amount);

  double get remaining => income - totalExpense;

  double getTotalSpentForCategory(String categoryname) {
    return expenses
        .where((e) => e.categoryName == categoryname)
        .fold(0.0, (sum, item) => sum + item.amount);
  }
}
