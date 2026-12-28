import 'package:flutter/material.dart';

import '../../service/budget_service.dart';
import '../../model/category.dart';

class AddExpensePopup extends StatefulWidget {
  final BudgetService budgetService;
  final VoidCallback onExpenseAdded;

  const AddExpensePopup({
    super.key,
    required this.budgetService,
    required this.onExpenseAdded,
  });

  @override
  State<AddExpensePopup> createState() => _AddExpensePopupState();
}

class _AddExpensePopupState extends State<AddExpensePopup> {
  Category? selectedCategory;
  final TextEditingController amountController = TextEditingController();
  String? errorMessage;

  @override
  void dispose() {
    amountController.dispose();
    super.dispose();
  }

  void closeIcon() {
    Navigator.pop(context);
  }

  void _addExpense() {
    final amount = double.tryParse(amountController.text.trim());

    if (selectedCategory == null) {
      setState(() {
        errorMessage = "Please select a category";
      });
      return;
    }

    if (amount == null || !amount.isFinite) {
      setState(() {
        errorMessage = "Please enter a valid amount!";
      });
      return;
    }

    try {
      widget.budgetService.addExpense(
        amount: amount,
        date: DateTime.now(),
        categoryName: selectedCategory!.name,
      );

      widget.onExpenseAdded();

      Navigator.pop(context);
    } catch (e) {
      setState(() {
        errorMessage = e.toString();
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.only(
            left: 24,
            right: 24,
            top: 20,
            bottom: MediaQuery.of(context).viewInsets.bottom + 24,
          ),

          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    "Add Expense",
                    style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
                  ),

                  IconButton(onPressed: closeIcon, icon: Icon(Icons.close)),
                ],
              ),

              SizedBox(height: 15),

              Text(
                "Choose Category",
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.w500),
              ),

              SizedBox(height: 10),

              DropdownButtonFormField<Category>(
                initialValue: selectedCategory,
                decoration: InputDecoration(
                  border: OutlineInputBorder(),
                  fillColor: Colors.grey.shade100,
                  filled: true,
                ),
                hint: Text("Select Category"),

                items: widget.budgetService.categories.map((category) {
                  return DropdownMenuItem<Category>(
                    value: category,
                    child: Text(category.name),
                  );
                }).toList(),

                onChanged: (value) {
                  setState(() {
                    selectedCategory = value;
                  });
                },
              ),

              SizedBox(height: 15),

              Text(
                "Amount (\$)",
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.w500),
              ),

              SizedBox(height: 10),

              TextField(
                controller: amountController,
                keyboardType: TextInputType.numberWithOptions(decimal: true),
                decoration: InputDecoration(
                  hintText: "Enter amount",
                  border: OutlineInputBorder(),
                  filled: true,
                  fillColor: Colors.grey.shade100,
                ),
              ),

              SizedBox(height: 15),

              if (errorMessage != null) ...[
                Text(errorMessage!, style: TextStyle(color: Colors.red)),
              ],

              SizedBox(height: 15),

              Center(
                child: ElevatedButton(
                  onPressed: _addExpense,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.black,
                    foregroundColor: Colors.white,
                    minimumSize: Size(180, 50),
                  ),
                  child: Text("Add Expense", style: TextStyle(fontSize: 16)),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
