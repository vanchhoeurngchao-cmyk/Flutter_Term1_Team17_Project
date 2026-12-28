import 'package:test/test.dart';
import 'package:pocketwise/model/plan_period.dart';
import 'package:pocketwise/service/budget_service.dart';

void main() {
  group('BudgetService', () {
      test('creates a budget plan', () {
        final service = BudgetService();

        service.createPlan(period: PlanPeriod.weekly, income: 35);
        final now = DateTime.now();

        service.setCategoryLimit('Groceries', 25);

        expect(service.currentPlan!.income, 35);
        expect(service.currentPlan!.period, PlanPeriod.weekly);
        expect(
          service.currentPlan!.startDate,
          DateTime(now.year, now.month, now.day),
        );
        expect(service.currentPlan!.categoryLimits['Groceries']!.limit, 25);
      });

      test('adds an expense successfully', () {
        final service = BudgetService();

        service.createPlan(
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
        final service = BudgetService();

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
        final service = BudgetService();

        service.createPlan(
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
        final service = BudgetService();

        service.createPlan(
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
        final service = BudgetService();

        service.createPlan(
          period: PlanPeriod.weekly,
          startDate: DateTime.now(),
          income: 35,
        );

        expect(() => service.setCategoryLimit('Groceries', -25), throwsException);
      });

      test('validates weekly income range', () {
        final service = BudgetService();

        expect(
          () => service.createPlan(period: PlanPeriod.weekly, income: 24),
          throwsException,
        );

        expect(
          () => service.createPlan(period: PlanPeriod.weekly, income: 501),
          throwsException,
        );

        service.createPlan(period: PlanPeriod.weekly, income: 25);
        expect(service.currentPlan!.income, 25);

        service.createPlan(period: PlanPeriod.weekly, income: 500);
        expect(service.currentPlan!.income, 500);
      });

      test('validates monthly income range', () {
        final service = BudgetService();

        expect(
          () => service.createPlan(period: PlanPeriod.monthly, income: 99),
          throwsException,
        );

        expect(
          () => service.createPlan(period: PlanPeriod.monthly, income: 2001),
          throwsException,
        );

        service.createPlan(period: PlanPeriod.monthly, income: 100);
        expect(service.currentPlan!.income, 100);

        service.createPlan(period: PlanPeriod.monthly, income: 2000);
        expect(service.currentPlan!.income, 2000);
      });

      test('calculates budget end date correctly', () {
        final service = BudgetService();

        service.createPlan(
          period: PlanPeriod.weekly,
          startDate: DateTime(2026, 12, 25),
          income: 70,
        );

        expect(service.currentPlan!.endDate, DateTime(2026, 12, 31));

        service.createPlan(
          period: PlanPeriod.monthly,
          startDate: DateTime(2027, 2, 1),
          income: 300,
        );

        expect(service.currentPlan!.endDate, DateTime(2027, 3, 2));
      });

      test('updates existing category limit', () {
        final service = BudgetService();

        service.createPlan(period: PlanPeriod.weekly, income: 70);

        service.setCategoryLimit('Groceries', 30);
        service.setCategoryLimit('Transportation', 20);

        service.setCategoryLimit('Groceries', 40);

        expect(service.currentPlan!.categoryLimits['Groceries']!.limit, 40);
        expect(service.currentPlan!.categoryLimits.length, 2);
      });

      test('removes a category limit', () {
        final service = BudgetService();

        service.createPlan(period: PlanPeriod.weekly, income: 70);

        service.setCategoryLimit('Groceries', 30);
        service.setCategoryLimit('Transportation', 20);

        service.removeCategoryLimit('Groceries');

        expect(service.currentPlan!.categoryLimits['Groceries'], isNull);
        expect(service.currentPlan!.categoryLimits.length, 1);
        expect(service.currentPlan!.categoryLimits['Transportation']!.limit, 20);
      });

      test('rejects category limits exceeding income', () {
        final service = BudgetService();

        service.createPlan(period: PlanPeriod.weekly, income: 70);

        service.setCategoryLimit('Groceries', 40);
        service.setCategoryLimit('Transportation', 30);

        expect(
          () => service.setCategoryLimit('Entertainment', 10),
          throwsException,
        );

        expect(service.currentPlan!.categoryLimits.length, 2);
      });

      test('rejects expense outside budget period', () {
        final service = BudgetService();

        service.createPlan(
          period: PlanPeriod.weekly,
          startDate: DateTime(2025, 1, 10),
          income: 70,
        );

        expect(
          () => service.addExpense(
            amount: 10,
            date: DateTime(2025, 1, 9),
            categoryName: 'Groceries',
          ),
          throwsException,
        );
      });

      test('rejects expense exceeding remaining budget', () {
        final service = BudgetService();

        service.createPlan(period: PlanPeriod.weekly, income: 70);

        service.addExpense(
          amount: 50,
          date: DateTime.now(),
          categoryName: 'Groceries',
        );

        expect(
          () => service.addExpense(
            amount: 25,
            date: DateTime.now(),
            categoryName: 'Transportation',
          ),
          throwsException,
        );

        expect(service.currentPlan!.remaining, 20);
        expect(service.currentPlan!.expenses.length, 1);
      });
  });
}
