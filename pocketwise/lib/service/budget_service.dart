import '../model/plan_period.dart';
import '../model/actual_expense.dart';
import '../model/budget_plan.dart';

class Budgetservice {
  BudgetPlan? currentPlan;

  final List<String> categories = [
    "Groceries",
    "Transportation",
    "Education",
    "Utilities",
    "Housing",
    "Healthcare",
    "Emergency",
  ];

  String _idGenerator() {
    return DateTime.now().microsecondsSinceEpoch.toString();
  }

  BudgetPlan createPlan({
    required String name,
    required PlanPeriod period,
    required DateTime startDate,
    required double income,
  }) {
    BudgetPlan newPlan = BudgetPlan(
      id: _idGenerator(),
      name: name,
      period: period,
      startDate: startDate,
      income: income,
    );

    currentPlan = newPlan;
    return newPlan;
  }

  void setCategoryLimit(String categoryName, double limit) {
    if (currentPlan == null) {
      throw Exception("No Activie plan! Please create Plan first.");
    }

    if (!categories.contains(categoryName)) {
      throw Exception("Invalid Category!");
    }

    if (limit < 0) {
      throw Exception("Limit can't be negative!");
    }

    currentPlan!.setCategoryLimit(categoryName, limit);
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

    if (!categories.contains(categoryName)) {
      throw Exception("Invalid Category!");
    }

    if (date.isBefore(currentPlan!.startDate) ||
        date.isAfter(currentPlan!.endDate)) {
      throw Exception("Expense date must stay between the plan period");
    }

    ActualExpense expense = ActualExpense(
      id: _idGenerator(),
      amount: amount,
      date: date,
      categoryName: categoryName,
    );

    currentPlan!.addExpense(expense);
    return expense;
  }

  String getSpendingPaceMessage() {
    if (currentPlan == null) {
      return "";
    }

    DateTime now = DateTime.now();
    if (now.isAfter(currentPlan!.endDate)) {
      return "";
    }

    int totalDays = currentPlan!.endDate
        .difference(currentPlan!.startDate)
        .inDays;
    int daysPassed = now.difference(currentPlan!.startDate).inDays;

    if (daysPassed <= 0) {
      daysPassed = 1;
    }

    double expectedPercentage = (daysPassed / totalDays) * 100;
    double actualPercentage =
        (currentPlan!.totalExpense / currentPlan!.income) * 100;

    if (actualPercentage > expectedPercentage + 10) {
      return "Slow down! You have spent ${actualPercentage.toStringAsFixed(0)}% of your budget, but only ${expectedPercentage.toStringAsFixed(0)}% of time has passed";
    } else {
      return "Great Job! You are spending at a healthy pace.";
    }
  }

  double getDailySuggestion() {
    if (currentPlan == null) {
      return 0.0;
    }

    DateTime now = DateTime.now();
    int daysLeft = currentPlan!.endDate.difference(now).inDays;

    if (daysLeft <= 0) {
      return 0.0;
    }

    return currentPlan!.remaining / daysLeft;
  }

  String getMostSpentCategory() {
    if (currentPlan == null || currentPlan!.expenses.isEmpty) {
      return "None";
    }

    double hightestAmount = 0.0;
    String topCategory = "None";

    for (var c in categories) {
      double spent = currentPlan!.getTotalSpentForCategory(c);
      if (spent > hightestAmount) {
        hightestAmount = spent;
        topCategory = c;
      }
    }

    if (hightestAmount == 0) {
      return "None";
    }

    return "$topCategory (\$${hightestAmount.toStringAsFixed(2)})";
  }

  bool isCategoryOverspent(String categoryName) {
    if (currentPlan == null) {
      return false;
    }

    double limit = currentPlan!.categoryLimits[categoryName] ?? 0.00;
    double spent = currentPlan!.getTotalSpentForCategory(categoryName);

    if (spent > limit) {
      return true;
    }

    return false;
  }
}
