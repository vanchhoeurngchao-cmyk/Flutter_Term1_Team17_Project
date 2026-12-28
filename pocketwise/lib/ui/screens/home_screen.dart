import 'package:flutter/material.dart';
import 'package:pocketwise/ui/widgets/add_expense_popup.dart';

import '../../service/budget_service.dart';
import '../../service/budget_analysis_service.dart';
import '../widgets/transaction_tile.dart';
import 'expense_summary_screen.dart';
import 'analytics_screen.dart';

enum HomeTab { home, expenses, analytics }

class HomeScreen extends StatefulWidget {
  final BudgetService budgetService;
  const HomeScreen({super.key, required this.budgetService});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  HomeTab selectedTab = HomeTab.home;
  late BudgetAnalysisService analysisService;
  final List<String> months = [
    'January',
    'February',
    'March',
    'April',
    'May',
    'June',
    'July',
    'August',
    'September',
    'October',
    'November',
    'December',
  ];

  String formatDate(DateTime date) {
    String month = months[date.month - 1].substring(0, 3);

    return "${date.day} $month, ${date.year}";
  }

  @override
  void initState() {
    super.initState();

    analysisService = BudgetAnalysisService(
      budgetService: widget.budgetService,
    );
  }

  void _addExpensePopup() {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.white,

      builder: (context) {
        return AddExpensePopup(
          budgetService: widget.budgetService,
          onExpenseAdded: () {
            setState(() {});
          },
        );
      },
    );
  }

  void _changedTab(HomeTab tab) {
    setState(() {
      selectedTab = tab;
    });
  }

  void _viewAll() {
    _changedTab(HomeTab.expenses);
  }

  @override
  Widget build(BuildContext context) {
    final plan = widget.budgetService.currentPlan!;

    final title = switch (selectedTab) {
      HomeTab.home => months[plan.startDate.month - 1],
      HomeTab.expenses => "Expenses",
      HomeTab.analytics => "Analytics",
    };

    final homeDashboard = ListView(
      padding: EdgeInsets.all(20),
      children: [
        Container(
          padding: EdgeInsets.all(20),
          decoration: BoxDecoration(
            color: Colors.grey.shade200,
            borderRadius: BorderRadius.circular(12),
          ),

          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    "Remaining",
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                  ),

                  Text(
                    "${analysisService.getDaysLeft()} Days Left",
                    style: TextStyle(fontSize: 14),
                  ),
                ],
              ),

              SizedBox(height: 12),

              Text(
                "\$${plan.remaining.toStringAsFixed(2)}",
                style: TextStyle(fontSize: 32, fontWeight: FontWeight.bold),
              ),

              SizedBox(height: 12),

              Divider(),

              SizedBox(height: 12),

              Text("Daily Suggestion", style: TextStyle(fontSize: 16)),

              SizedBox(height: 8),

              Text(
                "\$${analysisService.getDailySuggestion().toStringAsFixed(2)}",
                style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
              ),
            ],
          ),
        ),

        SizedBox(height: 20),

        Container(
          padding: EdgeInsets.all(20),
          decoration: BoxDecoration(
            border: Border.all(color: Colors.grey),
            borderRadius: BorderRadius.circular(12),
          ),

          child: Column(
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text("Total Expense"),
                      SizedBox(height: 6),
                      Text(
                        "\$${plan.totalExpense.toStringAsFixed(2)}",
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),

                  Column(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      Text("Income"),
                      SizedBox(height: 6),
                      Text(
                        "\$${plan.income.toStringAsFixed(2)}",
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                ],
              ),

              SizedBox(height: 16),

              LinearProgressIndicator(
                value: analysisService.getSpendingProgress(),
                minHeight: 12,
                backgroundColor: Colors.grey.shade300,
                color: Colors.blue,
              ),
            ],
          ),
        ),

        SizedBox(height: 20),

        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              "Expenses",
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),

            TextButton(onPressed: _viewAll, child: Text("View all")),
          ],
        ),

        SizedBox(height: 12),

        if (plan.expenses.isEmpty)
          Center(
            child: Text(
              "No expenses recorded yet.",
              style: TextStyle(color: Colors.grey),
            ),
          ),

        for (var expense in plan.expenses.reversed.take(3))
          TransactionTile(expense: expense),
      ],
    );

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              title,
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),

            Text(
              "${formatDate(plan.startDate)} - ${formatDate(plan.endDate)}",
              style: TextStyle(fontSize: 13, color: Colors.grey),
            ),
          ],
        ),
        actions: [IconButton(onPressed: null, icon: Icon(Icons.settings))],
      ),

      body: switch (selectedTab) {
        HomeTab.home => homeDashboard,
        HomeTab.expenses => ExpenseSummaryScreen(
          budgetService: widget.budgetService,
        ),
        HomeTab.analytics => AnalyticsScreen(
          budgetService: widget.budgetService,
        ),
      },

      bottomNavigationBar: BottomNavigationBar(
        currentIndex: selectedTab.index,
        onTap: (index) {
          _changedTab(HomeTab.values[index]);
        },

        selectedItemColor: Colors.blue,
        unselectedItemColor: Colors.grey,
        backgroundColor: Colors.white,

        items: [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: "Home"),

          BottomNavigationBarItem(
            icon: Icon(Icons.receipt_long),
            label: "Expenses",
          ),

          BottomNavigationBarItem(
            icon: Icon(Icons.bar_chart),
            label: "Analytics",
          ),
        ],
      ),

      floatingActionButton: selectedTab == HomeTab.home
      ? FloatingActionButton(
          onPressed: _addExpensePopup,
          backgroundColor: Colors.blue,
          child: Icon(Icons.add, color: Colors.white),
        )
      : null,
    );
  }
}
