import './plan_period.dart';
import './actual_expense.dart';
import './category.dart';

class BudgetPlan {
  final String id;
  final PlanPeriod period;
  DateTime startDate;
  double income;

  final List<ActualExpense> expenses = [];

  final Map<String, CategoryLimit> categoryLimits = {};

  BudgetPlan({
    required this.id,
    required this.period,
    required this.startDate,
    required this.income,
  });

  DateTime get endDate => period.calculateEndDate(startDate);

  void addExpense(ActualExpense expense) {
    expenses.add(expense);
  }

  void setCategoryLimit(Category category, double limit) {
    categoryLimits[category.name] = CategoryLimit(
      category: category,
      limit: limit,
    );
  }

  void removeCategoryLimit(String categoryName) {
    categoryLimits.remove(categoryName);
  }

  double get totalExpense =>
      expenses.fold(0.0, (sum, item) => sum + item.amount);

  double get remaining => income - totalExpense;

  double getTotalSpentForCategory(String categoryName) {
    return expenses
        .where((e) => e.category.name == categoryName)
        .fold(0.0, (sum, item) => sum + item.amount);
  }
}
