import 'package:flutter/material.dart';

import '../../service/budget_service.dart';
import '../../service/budget_analysis_service.dart';

class AnalyticsScreen extends StatelessWidget {
  final BudgetService budgetService;
  const AnalyticsScreen({super.key, required this.budgetService});

  Widget _buildCategoryCard(
    String categoryName,
    BudgetAnalysisService analysisService,
  ) {
    final plan = budgetService.currentPlan!;
    final spent = plan.getTotalSpentForCategory(categoryName);
    final categoryLimit = plan.categoryLimits[categoryName];
    final isOverspent = analysisService.isCategoryOverspent(categoryName);

    return Container(
      margin: EdgeInsets.only(bottom: 12),
      padding: EdgeInsets.all(16),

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
                categoryName,
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
              ),

              Text(
                "\$${spent.toStringAsFixed(2)}",
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
              ),
            ],
          ),

          SizedBox(height: 4),

          Text(
            categoryLimit == null
                ? "No limit"
                : "Limit: \$${categoryLimit.limit.toStringAsFixed(2)}",
            style: TextStyle(fontSize: 13, color: Colors.grey.shade700),
          ),
          if (categoryLimit != null) ...[
            SizedBox(height: 10),

            LinearProgressIndicator(
              value: analysisService.getCategoryProgress(categoryName),
              minHeight: 12,
              backgroundColor: Colors.white,
              color: isOverspent ? Colors.red : Colors.blue,
            ),
          ],
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final plan = budgetService.currentPlan!;

    final analysisService = BudgetAnalysisService(budgetService: budgetService);

    final topCategory = analysisService.getMostSpentCategory();

    final topAmount = plan.getTotalSpentForCategory(topCategory);

    final message = analysisService.getSpendingPaceMessage();

    final overSpentCategories = budgetService.categories.where((category) {
      return analysisService.isCategoryOverspent(category.name);
    }).toList();

    final breakdownCategories = budgetService.categories.where((category) {
      double spent = plan.getTotalSpentForCategory(category.name);

      bool hasLimit = plan.categoryLimits.containsKey(category.name);

      return (spent > 0 || hasLimit) &&
        !analysisService.isCategoryOverspent(category.name);
    }).toList();

    if (plan.expenses.isEmpty && plan.categoryLimits.isEmpty) {
      return Center(
        child: Text(
          "No expenses recorded yet.",
          style: TextStyle(color: Colors.grey),
        ),
      );
    }

    return ListView(
      padding: EdgeInsets.all(20),
      children: [
        if (plan.expenses.isNotEmpty) ...[
          Container(
            padding: EdgeInsets.all(20),

            decoration: BoxDecoration(
              color: Colors.grey.shade200,
              borderRadius: BorderRadius.circular(12),
            ),

            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  "Highest Spending Category",
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                SizedBox(height: 16),

                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      topCategory,
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold, 
                      ),
                    ),

                    Text(
                      "\$${topAmount.toStringAsFixed(2)}",
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),

          SizedBox(height: 12),

          if(message.isNotEmpty)
            Container(
              padding: EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: message.startsWith("Slow down")
                  ? Colors.red.shade100
                  : Colors.green.shade100,

                borderRadius: BorderRadius.circular(12),
              ),

              child: Text(
                message,
                style: TextStyle(
                  fontSize: 15,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),

            SizedBox(height: 24),
        ],

          if(overSpentCategories.isNotEmpty) ...[
            Text(
              "Overspent Category",
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),

            SizedBox(height: 12),

            for(var category in overSpentCategories)
              _buildCategoryCard(
                category.name, 
                analysisService
              ),

            SizedBox(height: 16),
          ],

          if(breakdownCategories.isNotEmpty) ...[
            Text(
              "Cost Breakdown",
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),

            SizedBox(height: 12),

            for(var category in breakdownCategories)
              _buildCategoryCard(
                category.name, 
                analysisService,
              ),
          ],
      ],
    );
  }
}
