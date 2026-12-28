import 'package:flutter/material.dart';
import './service/budget_service.dart';
import './ui/screens/create_plan_screen.dart';

class PocketWiseApp extends StatelessWidget {
  final BudgetService budgetService = BudgetService();
  PocketWiseApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: "PocketWise",
      debugShowCheckedModeBanner: false,
      home: CreatePlanScreen(
        budgetService: budgetService
      ),
    );
  }
}

void main() {
  runApp(PocketWiseApp());
}
