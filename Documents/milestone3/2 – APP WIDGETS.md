# 2. APP WIDGETS

## 2.1. Screen Decomposition

PocketWise has five screens and one modal bottom sheet. The trees below show the main widgets in each screen. They omit spacing and styling details.

`PocketWiseApp` creates one `BudgetService` and passes it to `CreatePlanScreen`. Each subsequent screen receives the same service, so the plan, category limits and expenses stay available when the user switches tabs.

### I. CreatePlanScreen

This `StatefulWidget` stores the selected period and controls the income field. Weekly is selected by default. The plan starts on the day it is created and lasts 7 days for Weekly or 30 days for Monthly.

```text
CreatePlanScreen
└── Scaffold
    └── SafeArea → Padding → Column → Expanded → ListView
        ├── Text ("Create Your Plan")
        ├── Text ("Budget Period")
        ├── Row
        │   ├── Expanded → ElevatedButton ("Weekly")
        │   └── Expanded → ElevatedButton ("Monthly")
        ├── Text ("Income ($)")
        ├── TextField (income)
        ├── Text ("Your plan starts today.")
        ├── Text ("You can set category limits in the next step.")
        └── Center → ElevatedButton ("Create Plan")
```

If the income is invalid, a `SnackBar` displays an error. After the service creates the plan, `Navigator.pushReplacement` opens Category Limits.

### II. CategoryLimitsScreen

This `StatefulWidget` creates one `TextEditingController` per category in `initState()` and releases the controllers in `dispose()`. The eight rows come from `BudgetService.categories`.

```text
CategoryLimitsScreen
└── Scaffold
    └── SafeArea → Padding → Column
        ├── Expanded → ListView
        │   ├── Text ("Set Category Limits")
        │   ├── Text (instructions for optional limits)
        │   └── Padding → Row (once per category)
        │       ├── Expanded → Text (category name)
        │       └── SizedBox → TextField (limit in dollars)
        ├── ElevatedButton ("Continue")
        └── TextButton ("Skip")
```

- **Continue** checks the inputs and saves the entered limits. A blank field leaves the category without a limit. A zero limit means any positive spending exceeds it.
- If the total exceeds the plan income, the screen removes any limits saved during that attempt and shows an error. The user can correct the fields and try again.
- **Skip** opens Home without saving any entries. Both successful paths replace the setup screen with Home.

### III. HomeScreen

This `StatefulWidget` keeps the selected tab in `selectedTab`, which starts at `HomeTab.home`. When the user taps the bottom bar, `HomeTab.values[index]` converts the tapped index to a tab. `_changedTab()` updates the selection with `setState()`. **View all** uses the same method to select `HomeTab.expenses`.

All three tabs share one `Scaffold`. Two `switch` expressions use `selectedTab` to choose the title and body. Home shows the plan's start month as its title. The other titles are “Expenses” and “Analytics”. The plan dates and disabled Settings icon stay visible on every tab.

```text
HomeScreen
└── Scaffold
    ├── AppBar
    │   ├── Column → Text (tab title), Text (plan date range)
    │   └── IconButton (Settings, disabled)
    ├── Body (selected tab)
    │   ├── HomeTab.home → homeDashboard
    │   ├── HomeTab.expenses → ExpenseSummaryScreen
    │   └── HomeTab.analytics → AnalyticsScreen
    ├── FloatingActionButton (+, Home only) → AddExpensePopup
    └── BottomNavigationBar (currentIndex = selectedTab.index)
        ├── BottomNavigationBarItem ("Home")
        ├── BottomNavigationBarItem ("Expenses")
        └── BottomNavigationBarItem ("Analytics")
```

The local variable `homeDashboard` holds a `ListView`. When the popup saves an expense, its `onExpenseAdded` callback calls `setState()` to refresh the dashboard.

```text
homeDashboard
└── ListView
    ├── Container → Column
    │   ├── Row → Text ("Remaining"), Text (days left)
    │   ├── Text (remaining balance)
    │   ├── Divider
    │   ├── Text ("Daily Suggestion")
    │   └── Text (suggested daily amount)
    ├── Container → Column
    │   ├── Row → Column (total expense), Column (income)
    │   └── LinearProgressIndicator (share of income spent)
    ├── Row → Text ("Expenses"), TextButton ("View all")
    └── Center → Text (empty message) or up to three recent TransactionTiles
```

### IV. ExpenseSummaryScreen

This `StatelessWidget` returns the content of the Expenses tab directly. It lists every expense in the active plan, most recently added first. The first transaction gets a date heading. Another heading appears whenever the date changes.

```text
ExpenseSummaryScreen
├── No expenses → Center → Text ("No expenses recorded yet.")
└── Otherwise → ListView.builder
    └── Column (one per expense)
        ├── Padding → Text (date heading when needed)
        └── TransactionTile
```

### V. AnalyticsScreen

This `StatelessWidget` uses `BudgetAnalysisService` and the active plan to build the Analytics tab. It shows the empty message only when the plan has neither expenses nor category limits. If the user sets a limit before recording any expenses, **Cost Breakdown** already shows the limit and $0.00 spent.

```text
AnalyticsScreen
├── No expenses and no limits → Center → Text ("No expenses recorded yet.")
└── Otherwise → ListView
    ├── With expenses → Container → Column
    │   ├── Text ("Highest Spending Category")
    │   └── Row → Text (category name), Text (total spent)
    ├── With expenses → Container → Text (spending pace message, when available)
    ├── Text ("Overspent Category") and matching category cards
    └── Text ("Cost Breakdown") and remaining category cards
```

The two category sections appear only when they have matching categories. **Overspent Category** lists categories where spending exceeds the limit. **Cost Breakdown** lists other categories that have spending or a limit.

The helper `_buildCategoryCard()` shows the category name and amount spent. A category with a limit shows its limit and a progress bar. The bar is red when spending exceeds the limit and blue otherwise. A category without a limit shows “No limit” and no bar.

## 2.2. Reusable Widgets

Both widgets are defined in `lib/ui/widgets/`. The popup opens from Home, and the transaction tile is shared by two screens.

| Widget | Type | Used by | Required inputs |
| --- | --- | --- | --- |
| `AddExpensePopup` | `StatefulWidget` | `HomeScreen` | `BudgetService budgetService`, `VoidCallback onExpenseAdded` |
| `TransactionTile` | `StatelessWidget` | `HomeScreen`, `ExpenseSummaryScreen` | `ActualExpense expense` |

### I. AddExpensePopup

Home opens this widget with `showModalBottomSheet()`. The user can select any category, including one without a limit. The popup records today's date automatically.

```text
AddExpensePopup
└── SafeArea → SingleChildScrollView → Padding → Column
    ├── Row → Text ("Add Expense"), IconButton (close)
    ├── Text ("Choose Category")
    ├── DropdownButtonFormField<Category>
    ├── Text ("Amount ($)")
    ├── TextField (amount)
    ├── Text (validation error, when present)
    └── Center → ElevatedButton ("Add Expense")
```

If the service rejects an expense, the popup stays open and shows the error. On success, `onExpenseAdded` calls back to Home, which uses `setState()` to refresh the dashboard. The popup then closes.

### II. TransactionTile

Each tile displays one expense. Home selects the latest three entries, while Expenses supplies the full list and adds the date headings.

```text
TransactionTile
└── Container → ListTile
    ├── Icon (receipt)
    ├── Text (category name)
    └── Text (amount in dollars, two decimal places)
```
