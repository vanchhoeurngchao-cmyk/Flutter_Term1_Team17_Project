import 'package:test/test.dart';
import 'package:pocketwise/model/plan_period.dart';
import 'package:pocketwise/service/budget_service.dart';
import 'package:pocketwise/service/budget_analysis_service.dart';

void main(){
  group('BudgetAnalysisService', () {
    test('calculates daily suggestion correctly', () {
      final service = BudgetService();
      final analysisService = BudgetAnalysisService(
        budgetService: service,
      );

      service.createPlan(
        period: PlanPeriod.weekly,
        startDate: DateTime.now(),
        income: 35,
      );

      double suggestion = analysisService.getDailySuggestion();
      expect(suggestion, 5.0);
    });

    test('detects spending pace (Slow down warning)', () {
      final service = BudgetService();
      final analysisService = BudgetAnalysisService(
        budgetService: service,
      );

      final startDate = DateTime.now().subtract(Duration(days: 3));

      service.createPlan(
        period: PlanPeriod.weekly,
        startDate: startDate,
        income: 35,
      );

      service.addExpense(
        amount: 30,
        date: DateTime.now(),
        categoryName: 'Groceries',
      );

      expect(analysisService.getSpendingPaceMessage(), contains("Slow down!"));
    });

    test('detects spending pace (Healthy pace)', () {
      final service = BudgetService();
      final analysisService = BudgetAnalysisService(
        budgetService: service,
      );

      final startDate = DateTime.now().subtract(Duration(days: 3));

      service.createPlan(
        period: PlanPeriod.weekly,
        startDate: startDate,
        income: 35,
      );

      service.addExpense(
        amount: 10,
        date: DateTime.now(),
        categoryName: 'Groceries',
      );

      expect(analysisService.getSpendingPaceMessage(), contains("Great Job!"));
    });

    test('find the most spent category', () {
      final service = BudgetService();
      final analysisService = BudgetAnalysisService(
        budgetService: service,
      );

      service.createPlan(
        period: PlanPeriod.weekly,
        startDate: DateTime.now(),
        income: 70,
      );

      service.addExpense(
        amount: 10,
        date: DateTime.now(),
        categoryName: 'Groceries',
      );

      service.addExpense(
        amount: 30,
        date: DateTime.now(),
        categoryName: 'Utilities',
      );

      service.addExpense(
        amount: 20,
        date: DateTime.now(),
        categoryName: 'Transportation',
      );

      expect(analysisService.getMostSpentCategory(), contains("Utilities"));
    });

    test('detects if a category is overspent', () {
      final service = BudgetService();
      final analysisService = BudgetAnalysisService(
        budgetService: service,
      );

      service.createPlan(
        period: PlanPeriod.weekly,
        startDate: DateTime.now(),
        income: 35,
      );

      service.setCategoryLimit("Groceries", 15);

      service.addExpense(
        amount: 10,
        date: DateTime.now(),
        categoryName: 'Groceries',
      );
      expect(analysisService.isCategoryOverspent("Groceries"), false);
      expect(analysisService.getCategoryProgress("Groceries"), 10 / 15);

      service.addExpense(
        amount: 10,
        date: DateTime.now(),
        categoryName: 'Groceries',
      );
      expect(analysisService.isCategoryOverspent("Groceries"), true);
      expect(analysisService.getCategoryProgress("Groceries"), 1.0);
    });

    test('category without limit is not overspent', () {
      final service = BudgetService();
      final analysisService = BudgetAnalysisService(
        budgetService: service,
      );

      service.createPlan(period: PlanPeriod.weekly, income: 70);

      service.addExpense(
        amount: 20,
        date: DateTime.now(),
        categoryName: 'Entertainment',
      );

      expect(analysisService.isCategoryOverspent('Entertainment'), false);
    });
  });
}