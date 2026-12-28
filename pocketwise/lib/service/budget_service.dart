import '../model/plan_period.dart';
import '../model/actual_expense.dart';
import '../model/budget_plan.dart';
import '../model/category.dart';

class BudgetService {
  BudgetPlan? currentPlan;

  final List<Category> categories = [
    Category(id: '1', name: "Groceries"),
    Category(id: '2', name: "Transportation"),
    Category(id: '3', name: "Education"),
    Category(id: '4', name: "Utilities"),
    Category(id: '5', name: "Housing"),
    Category(id: '6', name: "Healthcare"),
    Category(id: '7', name: "Emergency"),
    Category(id: '8', name: 'Entertainment'),
  ];

  String _idGenerator() {
    return DateTime.now().microsecondsSinceEpoch.toString();
  }

  Category _getCategory(String categoryName) {
    return categories.firstWhere(
      (category) => category.name == categoryName,
      orElse: () => throw Exception("Invalid category!"),
    );
  }

  BudgetPlan createPlan({
    required PlanPeriod period,
    DateTime? startDate,
    required double income,
  }) {
    if (period == PlanPeriod.weekly && (income < 25 || income > 500)) {
      throw Exception("Weekly income must be between \$25 and \$500!");
    }

    if (period == PlanPeriod.monthly && (income < 100 || income > 2000)) {
      throw Exception("Monthly income must be between \$100 and \$2000!");
    }

    DateTime now = startDate ?? DateTime.now();

    DateTime today = DateTime(now.year, now.month, now.day);

    BudgetPlan newPlan = BudgetPlan(
      id: _idGenerator(),
      period: period,
      startDate: today,
      income: income,
    );

    currentPlan = newPlan;
    return newPlan;
  }

  void setCategoryLimit(String categoryName, double limit) {
    if (currentPlan == null) {
      throw Exception("No Activie plan! Please create Plan first.");
    }

    Category category = _getCategory(categoryName);

    if (limit < 0) {
      throw Exception("Limit can't be negative!");
    }

    double totalLimits = 0;

    for (var item in currentPlan!.categoryLimits.values) {
      if (item.category.name != categoryName) {
        totalLimits += item.limit;
      }
    }

    if (totalLimits + limit > currentPlan!.income) {
      throw Exception("Total category limits is over income!");
    }

    currentPlan!.setCategoryLimit(category, limit);
  }

  void removeCategoryLimit(String categoryName) {
    if (currentPlan == null) {
      throw Exception("No Activie plan! Please create Plan first.");
    }

    _getCategory(categoryName);

    currentPlan!.removeCategoryLimit(categoryName);
  }

  ActualExpense addExpense({
    required double amount,
    required DateTime date,
    required String categoryName,
  }) {
    if (currentPlan == null) {
      throw Exception("No Active plan! Please create Plan first.");
    }

    if (amount <= 0) {
      throw Exception("The amount must be greater than 0!");
    }

    if (amount > currentPlan!.remaining) {
      throw Exception("Not enough remaining budget!");
    }

    Category category = _getCategory(categoryName);

    DateTime expenseDate = DateTime(date.year, date.month, date.day);

    if (expenseDate.isBefore(currentPlan!.startDate) ||
        expenseDate.isAfter(currentPlan!.endDate)) {
      throw Exception("Expense date must stay between the plan period");
    }

    if (expenseDate.isAfter(DateTime.now())) {
      throw Exception("Expense date cannot be in the future!");
    }

    ActualExpense expense = ActualExpense(
      id: _idGenerator(),
      amount: amount,
      date: expenseDate,
      category: category,
    );

    currentPlan!.addExpense(expense);
    return expense;
  }
}
