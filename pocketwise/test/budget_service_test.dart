import 'package:test/test.dart';
import 'package:pocketwise/model/plan_period.dart';
import 'package:pocketwise/service/budget_service.dart';

void main() {
  test('creates a budget plan', () {
    final budgetService = Budgetservice();

    budgetService.createPlan(
      'Semester Plan', 
      PlanPeriod.weekly, 
      DateTime(2024, 5, 1)
    );

    expect(budgetService.currentPlan!.name, 'Semester Plan');
  });

  test('archives the old plan when a new one is created', () {
    final budgetService = Budgetservice();

    budgetService.createPlan('Plan 1', PlanPeriod.monthly, DateTime(2024, 5, 1));
    budgetService.createPlan('Plan 2', PlanPeriod.weekly, DateTime(2024, 6, 1));

    // The old plan should be in the archive
    expect(budgetService.archivedPlans.length, 1);
    expect(budgetService.archivedPlans.first.name, 'Plan 1');
    
    // The new plan should be active
    expect(budgetService.currentPlan!.name, 'Plan 2');
  });

  test('rejects invalid income amounts', () {
    final budgetService = Budgetservice();
    
    budgetService.createPlan('Plan 1', PlanPeriod.monthly, DateTime(2024, 5, 1));

    expect(
      () => budgetService.addIncome(-50.0, 'Allowance', DateTime(2024, 5, 2), 'Test Note'), 
      throwsException
    );
  });

  test('allows expense exactly on the plan start date', () {
    final budgetService = Budgetservice();
    
    final food = budgetService.addCategory('Food', 100.0);
    budgetService.createPlan('Plan 1', PlanPeriod.weekly, DateTime(2024, 5, 1));

    budgetService.addExpense(20.0, DateTime(2024, 5, 1), food, 'Lunch');

    expect(budgetService.currentPlan!.expenses.first.amount, 20.0);
  });

  test('rejects expense outside the plan period', () {
    final budgetService = Budgetservice();
    
    final food = budgetService.addCategory('Food', 100.0);
    budgetService.createPlan('Plan 1', PlanPeriod.weekly, DateTime(2024, 5, 10));

    expect(
      () => budgetService.addExpense(15.0, DateTime(2024, 5, 5), food, 'Snack'), 
      throwsException
    );
  });

  test('detects an overspent category', () {
    final budgetService = Budgetservice();
    
    final food = budgetService.addCategory('Food', 100.0);
    
    budgetService.createPlan('Plan 1', PlanPeriod.monthly, DateTime(2024, 5, 1));
    
    budgetService.addExpense(50.0, DateTime(2024, 5, 2), food, 'Lunch');
    
    expect(budgetService.isCategoryOverSpent(food), false);

    budgetService.addExpense(60.0, DateTime(2024, 5, 3), food, 'Dinner');
    
    expect(budgetService.isCategoryOverSpent(food), true);
  });
  
  test('rejects a duplicate category name', () {
    final budgetService = Budgetservice();
    
    budgetService.addCategory('Food', 100.0);
    
    expect(() => budgetService.addCategory('food', 50.0), throwsException);
  });
}