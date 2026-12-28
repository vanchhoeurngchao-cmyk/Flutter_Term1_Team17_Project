import 'package:flutter/material.dart';

import '../../model/plan_period.dart';
import '../../service/budget_service.dart';
import 'category_limits_screen.dart';

class CreatePlanScreen extends StatefulWidget {
  final BudgetService budgetService;
  const CreatePlanScreen({super.key, required this.budgetService});

  @override
  State<CreatePlanScreen> createState() => _CreatePlanScreenState();
}

class _CreatePlanScreenState extends State<CreatePlanScreen> {
  PlanPeriod selectedPeriod = PlanPeriod.weekly;
  final TextEditingController incomeController = TextEditingController();

  @override
  void dispose() {
    incomeController.dispose();
    super.dispose();
  }

  void weeklyButton() {
    setState(() {
      selectedPeriod = PlanPeriod.weekly;
    });
  }

  void monthlyButton() {
    setState(() {
      selectedPeriod = PlanPeriod.monthly;
    });
  }

  void _createPlanButton() {
    final income = double.tryParse(incomeController.text.trim());

    if (income == null || !income.isFinite) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text("Please enter a valid income!")));
      return;
    }

    try {
      widget.budgetService.createPlan(period: selectedPeriod, income: income);
      Navigator.pushReplacement(
        context, 
        MaterialPageRoute(
          builder: (context) => CategoryLimitsScreen(
            budgetService: widget.budgetService,
          ),
        ),
      );

      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text("Plan created successfully!")));
    } catch (e) {
      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text(e.toString())));
    }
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
                    SizedBox(height: 30),
                    Text(
                      "Create Your Plan",
                      style: TextStyle(
                        fontSize: 26,
                        fontWeight: FontWeight.bold,
                      ),
                    ),

                    SizedBox(height: 40),

                    Text(
                      "Budget Period",
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w500,
                      ),
                    ),

                    SizedBox(height: 12),

                    Row(
                      children: [
                        Expanded(
                          child: ElevatedButton(
                            onPressed: weeklyButton,
                            style: ElevatedButton.styleFrom(
                              backgroundColor:
                                  selectedPeriod == PlanPeriod.weekly
                                  ? Colors.blue
                                  : Colors.grey.shade300,
                              foregroundColor:
                                  selectedPeriod == PlanPeriod.weekly
                                  ? Colors.white
                                  : Colors.black,
                            ),
                            child: Text("Weekly"),
                          ),
                        ),

                        SizedBox(width: 16),

                        Expanded(
                          child: ElevatedButton(
                            onPressed: monthlyButton,
                            style: ElevatedButton.styleFrom(
                              backgroundColor:
                                  selectedPeriod == PlanPeriod.monthly
                                  ? Colors.blue
                                  : Colors.grey.shade300,
                              foregroundColor:
                                  selectedPeriod == PlanPeriod.monthly
                                  ? Colors.white
                                  : Colors.black,
                            ),
                            child: Text("Monthly"),
                          ),
                        ),
                      ],
                    ),

                    SizedBox(height: 40),

                    Text(
                      "Income (\$)",
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w500,
                      ),
                    ),

                    SizedBox(height: 12),

                    TextField(
                      controller: incomeController,
                      keyboardType: TextInputType.numberWithOptions(
                        decimal: true,
                      ),
                      decoration: InputDecoration(
                        border: OutlineInputBorder(),
                        filled: true,
                        fillColor: Colors.grey.shade100,
                        label: Text("Income (\$)"),
                        hint: Text("Enter your income"),
                      ),
                    ),

                    SizedBox(height: 32),

                    Text(
                      "Your plan starts today.",
                      style: TextStyle(fontSize: 15),
                    ),

                    SizedBox(height: 16),

                    Text(
                      "You can set category limits in the next step.",
                      style: TextStyle(fontSize: 15),
                    ),

                    SizedBox(height: 50),

                    Center(
                      child: ElevatedButton(
                        onPressed: _createPlanButton,
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.black,
                          foregroundColor: Colors.white,
                        ),
                        child: Text(
                          "Create Plan",
                          style: TextStyle(fontSize: 16),
                        ),
                      ),
                    ),

                    SizedBox(height: 20),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
