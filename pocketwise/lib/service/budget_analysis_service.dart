import './budget_service.dart';

class BudgetAnalysisService {
  final BudgetService budgetService;

  BudgetAnalysisService({required this.budgetService});

  String getSpendingPaceMessage() {
    final plan = budgetService.currentPlan;

    if (plan == null) {
      return "";
    }

    DateTime now = DateTime.now();
    DateTime today = DateTime(now.year, now.month, now.day);

    if (today.isAfter(plan.endDate)) {
      return "";
    }

    int totalDays = plan.endDate.difference(plan.startDate).inDays + 1;
    int daysPassed = today.difference(plan.startDate).inDays + 1;

    double expectedPercentage = (daysPassed / totalDays) * 100;
    double actualPercentage = (plan.totalExpense / plan.income) * 100;

    if (actualPercentage > expectedPercentage + 10) {
      return "Slow down! You have spent ${actualPercentage.toStringAsFixed(0)}% of your budget, but only ${expectedPercentage.toStringAsFixed(0)}% of time has passed";
    } else {
      return "Great Job! You are spending at a healthy pace.";
    }
  }

  int getDaysLeft() {
    final plan = budgetService.currentPlan;

    if (plan == null) {
      return 0;
    }

    DateTime now = DateTime.now();
    DateTime today = DateTime(now.year, now.month, now.day);

    int daysLeft = plan.endDate.difference(today).inDays + 1;

    if (daysLeft <= 0) {
      return 0;
    }

    return daysLeft;
  }

  double getDailySuggestion() {
    final plan = budgetService.currentPlan;

    if (plan == null) {
      return 0.0;
    }

    int daysLeft = getDaysLeft();

    if (daysLeft <= 0 || plan.remaining <= 0) {
      return 0.0;
    }

    return plan.remaining / daysLeft;
  }

  double getSpendingProgress() {
    final plan = budgetService.currentPlan;

    if (plan == null || plan.income <= 0) {
      return 0.0;
    }

    double progress = plan.totalExpense / plan.income;

    if (progress > 1) {
      return 1.0;
    }

    return progress;
  }

  double getCategoryProgress(String categoryName) {
    final plan = budgetService.currentPlan;

    if (plan == null) {
      return 0.0;
    }

    final categoryLimit = plan.categoryLimits[categoryName];

    if (categoryLimit == null) {
      return 0.0;
    }

    double spent = plan.getTotalSpentForCategory(categoryName);

    if (categoryLimit.limit == 0) {
      return spent > 0 ? 1.0 : 0.0;
    }

    double progress = spent / categoryLimit.limit;

    if (progress > 1) {
      return 1.0;
    }

    return progress;
  }

  String getMostSpentCategory() {
    final plan = budgetService.currentPlan;

    if (plan == null || plan.expenses.isEmpty) {
      return "None";
    }

    double highestAmount = 0.0;
    String topCategory = "None";

    for (var c in budgetService.categories) {
      double spent = plan.getTotalSpentForCategory(c.name);

      if (spent > highestAmount) {
        highestAmount = spent;
        topCategory = c.name;
      }
    }

    return topCategory;
  }

  bool isCategoryOverspent(String categoryName) {
    final plan = budgetService.currentPlan;

    if (plan == null) {
      return false;
    }

    final categoryLimit = plan.categoryLimits[categoryName];

    if (categoryLimit == null) {
      return false;
    }

    double spent = plan.getTotalSpentForCategory(categoryName);

    return categoryLimit.isOverspent(spent);
  }
}
