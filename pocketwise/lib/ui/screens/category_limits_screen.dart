import 'package:flutter/material.dart';

import '../../service/budget_service.dart';
import 'home_screen.dart';

class CategoryLimitsScreen extends StatefulWidget {
  final BudgetService budgetService;
  const CategoryLimitsScreen({super.key, required this.budgetService});

  @override
  State<CategoryLimitsScreen> createState() => _CategoryLimitsScreenState();
}

class _CategoryLimitsScreenState extends State<CategoryLimitsScreen> {
  final Map<String, TextEditingController> controllers = {};

  @override
  void initState() {
    super.initState();

    for (var category in widget.budgetService.categories) {
      controllers[category.name] = TextEditingController();
    }
  }

  @override
  void dispose() {
    for (var controller in controllers.values) {
      controller.dispose();
    }

    super.dispose();
  }

  void _goHome() {
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(
        builder: (context) => HomeScreen(budgetService: widget.budgetService),
      ),
    );
  }

  void _saveLimit() {
    final Map<String, double> limits = {};

    for (var category in widget.budgetService.categories) {
      String input = controllers[category.name]!.text.trim();

      if (input.isNotEmpty) {
        double? amount = double.tryParse(input);

        if (amount == null || !amount.isFinite || amount < 0) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text("Please enter a valid amount for ${category.name}"),
            ),
          );

          return;
        }

        limits[category.name] = amount;
      }
    }

    final List<String> savedCategories = [];

    try {
      for (var categoryName in limits.keys) {
        widget.budgetService.setCategoryLimit(
          categoryName,
          limits[categoryName]!,
        );

        savedCategories.add(categoryName);
      }
    } catch (e) {
      for (var categoryName in savedCategories) {
        widget.budgetService.removeCategoryLimit(categoryName);
      }

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(e.toString()),
        ),
      );

      return;
    }

    _goHome();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,

      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.all(24),

          child: Column(
            children: [
              Expanded(
                child: ListView(
                  children: [
                    Text(
                      "Set Category Limits",
                      style: TextStyle(
                        fontSize: 26,
                        fontWeight: FontWeight.bold,
                      ),
                    ),

                    SizedBox(height: 14),

                    Text(
                      "Enter limits in dollars. Leave a field blank for no limit.",
                      style: TextStyle(
                        fontSize: 15,
                        color: Colors.grey.shade700,
                      ),
                    ),

                    SizedBox(height: 30),

                    for(var category in widget.budgetService.categories)
                      Padding(
                        padding: EdgeInsets.only(bottom: 18),

                        child: Row(
                          children: [
                            Expanded(
                              child: Text(
                                category.name,
                                style: TextStyle(
                                  fontSize: 16,
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                            ),

                            SizedBox(
                              width: 130,
                              child: TextField(
                                controller: controllers[category.name],
                                keyboardType: TextInputType.numberWithOptions(decimal: true),

                                decoration: InputDecoration(
                                  border: OutlineInputBorder(),

                                  contentPadding: EdgeInsets.all(12),
                                ),
                              ),
                            ),

                          ],
                        ),
                      ),
                  ],
                ),
              ),

              SizedBox(height: 16),

              ElevatedButton(
                onPressed: _saveLimit, 
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.black,
                  foregroundColor: Colors.white,

                  padding: EdgeInsets.symmetric(horizontal: 50, vertical: 15),
                ),
                child: Text(
                  "Continue",
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),

              TextButton(
                onPressed: _goHome, 
                child: Text(
                  "Skip",
                  style: TextStyle(
                    fontSize: 15,
                    color: Colors.grey,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
