import 'package:test/test.dart';
import 'package:pocketwise/model/plan_period.dart';
import 'package:pocketwise/service/budget_service.dart';

void main() {
  test('creates a budget plan', () {
    final service = Budgetservice();

    service.createPlan(
      name: "Student",
      period: PlanPeriod.weekly,
      startDate: DateTime.now(),
      income: 35,
    );

    service.setCategoryLimit('Groceries', 25);

    expect(service.currentPlan!.name, 'Student');
    expect(service.currentPlan!.income, 35);
    expect(service.currentPlan!.categoryLimits['Groceries'], 25);
  });



  test('adds an expense successfully', () {
    final service = Budgetservice();

    service.createPlan(
      name: "Student",
      period: PlanPeriod.weekly,
      startDate: DateTime.now(),
      income: 35,
    );

    service.setCategoryLimit('Groceries', 25);

    service.addExpense(
      amount: 2,
      date: DateTime.now(),
      categoryName: 'Groceries',
    );

    expect(service.currentPlan!.expenses.length, 1);
    expect(service.currentPlan!.totalExpense, 2);
    expect(service.currentPlan!.remaining, 33);
  });



  test('rejected expense if there is no active plan exists', () {
    final service = Budgetservice();

    expect(
      () => service.addExpense(
        amount: 2,
        date: DateTime.now(),
        categoryName: 'Groceries',
      ),
      throwsException,
    );
  });



  test('rejected invalid expense amount', () {
    final service = Budgetservice();

    service.createPlan(
      name: "Student",
      period: PlanPeriod.weekly,
      startDate: DateTime.now(),
      income: 35,
    );

    service.setCategoryLimit('Groceries', 25);

    expect(
      () => service.addExpense(
        amount: -5,
        date: DateTime.now(),
        categoryName: 'Groceries',
      ),
      throwsException,
    );
  });



  test('rejected an invalid category', () {
    final service = Budgetservice();

    service.createPlan(
      name: "Student",
      period: PlanPeriod.weekly,
      startDate: DateTime.now(),
      income: 35,
    );

    service.setCategoryLimit('Groceries', 25);

    expect(
      () => service.addExpense(
        amount: 2,
        date: DateTime.now(),
        categoryName: 'random',
      ),
      throwsException,
    );
  });



  test('rejected negative category limits', () {
    final service = Budgetservice();

    service.createPlan(
      name: "Student",
      period: PlanPeriod.weekly,
      startDate: DateTime.now(),
      income: 35,
    );

    expect(() => service.setCategoryLimit('Groceries', -25), throwsException);
  });



  test('calculates daily suggestion correctly', () {
    final service = Budgetservice();

    service.createPlan(
      name: "Student",
      period: PlanPeriod.weekly,
      startDate: DateTime.now(),
      income: 35,
    );

    double suggestion = service.getDailySuggestion();
    expect(suggestion, greaterThan(4));
    expect(suggestion, lessThan(6));
  });



  test('detects spending pace (Slow down warning)', () {
    final service = Budgetservice();

    final startDate = DateTime.now().subtract(Duration(days: 3));

    service.createPlan(
      name: "Student",
      period: PlanPeriod.weekly,
      startDate: startDate,
      income: 35,
    );

    service.addExpense(
      amount: 20,
      date: DateTime.now(),
      categoryName: 'Groceries',
    );

    expect(service.getSpendingPaceMessage(), contains("Slow down!"));
  });



  test('detects spending pace (Healthy pace)', () {
    final service = Budgetservice();

    final startDate = DateTime.now().subtract(Duration(days: 3));

    service.createPlan(
      name: "Student",
      period: PlanPeriod.weekly,
      startDate: startDate,
      income: 35,
    );

    service.addExpense(
      amount: 10,
      date: DateTime.now(),
      categoryName: 'Groceries',
    );

    expect(service.getSpendingPaceMessage(), contains("Great Job!"));
  });



  test('find the most spent category', () {
    final service = Budgetservice();

    service.createPlan(
      name: "Student",
      period: PlanPeriod.weekly,
      startDate: DateTime.now(),
      income: 35,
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

    expect(service.getMostSpentCategory(), contains("Utilities"));
    expect(service.getMostSpentCategory(), contains("30.00"));
  });



  test('detects if a category is overspent', () {
    final service = Budgetservice();

    service.createPlan(
      name: "Student",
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
    expect(service.isCategoryOverspent("Groceries"), false);

    service.addExpense(
      amount: 10,
      date: DateTime.now(),
      categoryName: 'Groceries',
    );
    expect(service.isCategoryOverspent("Groceries"), true);
  });
}