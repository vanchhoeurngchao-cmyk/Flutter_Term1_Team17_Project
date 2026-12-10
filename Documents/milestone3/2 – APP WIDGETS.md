# 2. APP WIDGETS

## 2.1. Screen Decomposition

Below is the widget breakdown for the PocketWise application, using standard Flutter widgets.

### I. CreatePlanScreen
```text
CreatePlanScreen
└── Scaffold
    └── Body (SingleChildScrollView)
        └── Column (padding: EdgeInsets.all(16))
            ├── Text ("Create Your Plan")
            ├── SizedBox (Spacing)
            ├── Text ("Start Date")
            ├── Container (Input Box - Date)
            ├── Text ("Income ($)")
            ├── Container (Input Box - Amount)
            ├── Text ("Budget Period")
            ├── Row
            │   ├── Expanded
            │   │   └── Container (Button - Weekly)
            │   └── Expanded
            │       └── Container (Button - Monthly)
            ├── Text ("Set Category Limits")
            ├── ListView (shrinkWrap: true, physics: NeverScrollableScrollPhysics)
            │   └── Row (Repeated 4 times based on UI)
            │       ├── Expanded (Text "Category Name")
            │       └── Expanded (Container Input Box - Amount)
            └── Container (Button - "Create Plan")
```

### II. HomeScreen
```text
HomeScreen
└── Scaffold
    ├── AppBar
    │   ├── leading: Container (Placeholder Box)
    │   ├── title: Column
    │   │   ├── Text ("December")
    │   │   └── Text ("08 Dec 26 - 14 Dec 26")
    │   └── actions: [ IconButton (Settings) ]
    ├── Body (SingleChildScrollView)
    │   ├── Container (Hero Card - Light Gray Background)
    │   │   └── Column
    │   │       ├── Row
    │   │       │   ├── Text ("Remaining")
    │   │       │   └── Text ("XDays Left")
    │   │       ├── Text ("$ XXX")
    │   │       ├── Divider
    │   │       ├── Text ("Daily Suggestion")
    │   │       └── Text ("$ XXX")
    │   ├── Container (Progress Card - Gray Border)
    │   │   ├── Row (Text "Total Expense", Text "Income")
    │   │   ├── Row (Text "$ XXX", Text "$ XXX")
    │   │   └── LinearProgressIndicator
    │   ├── Row
    │   │   ├── Text ("Expenses")
    │   │   └── TextButton ("View all")
    │   └── ListView (shrinkWrap: true)
    │       └── Container (Repeated List Items)
    │           └── Row (Icon Box, Text "Entertainment", Text "$XX.XX")
    ├── FloatingActionButton (+)
    └── BottomNavigationBar
        ├── Icon (Home - Active)
        ├── Icon (Expenses)
        └── Icon (Analytics)
```

### III. ExpenseSummaryScreen
```text
ExpenseSummaryScreen
└── Scaffold
    ├── AppBar
    │   ├── leading: Container (Placeholder Box)
    │   ├── title: Column
    │   │   ├── Text ("Expenses")
    │   │   └── Text ("08 Dec 26 - 14 Dec 26")
    │   └── actions: [ IconButton (Settings) ]
    ├── Body (ListView)
    │   ├── Text ("December 10")
    │   ├── Container (Expense Item - Gray Border)
    │   │   └── Row (Icon Box, Text "Entertainment", Text "$XX.XX")
    │   ├── Container (Expense Item - Gray Border)
    │   │   └── Row (Icon Box, Text "Entertainment", Text "$XX.XX")
    │   ├── Text ("December 9")
    │   └── Container (Expense Item - Gray Border)
    │       └── Row (Icon Box, Text "Entertainment", Text "$XX.XX")
    └── BottomNavigationBar
        ├── Icon (Home)
        ├── Icon (Expenses - Active)
        └── Icon (Analytics)
```

### IV. AnalyticsScreen
```text
AnalyticsScreen
└── Scaffold
    ├── AppBar
    │   ├── leading: Container (Placeholder Box)
    │   ├── title: Column
    │   │   ├── Text ("Analytics")
    │   │   └── Text ("08 Dec 26 - 14 Dec 26")
    │   └── actions: [ IconButton (Settings) ]
    ├── Body (SingleChildScrollView)
    │   ├── Container (Highest Spending Card)
    │   │   ├── Text ("Highest Spending Category")
    │   │   └── Row (Text "Entertainment", Text "$XXX.XX")
    │   ├── Container (Warning Box - Red Background)
    │   │   └── Text ("Warning message")
    │   ├── Text ("Overspent Category")
    │   ├── Container (Overspent Card)
    │   │   ├── Row (Text "Entertainment", Text "$ XXX.XX")
    │   │   ├── Text ("Limit: $XX.XX")
    │   │   └── LinearProgressIndicator (Full Width)
    │   ├── Text ("Cost Breakdown")
    │   ├── Container (Normal Card)
    │   │   ├── Row (Text "Transportation", Text "$ XXX.XX")
    │   │   ├── Text ("Limit: $XX.XX")
    │   │   └── LinearProgressIndicator (Partial Width)
    │   └── Container (Normal Card)
    │       ├── Row (Text "Groceries", Text "$ XXX.XX")
    │       ├── Text ("Limit: $XX.XX")
    │       └── LinearProgressIndicator (Partial Width)
    └── BottomNavigationBar
        ├── Icon (Home)
        ├── Icon (Expenses)
        └── Icon (Analytics - Active)
```

### V. AddExpensePopup
```text
AddExpensePopup (ModalBottomSheet)
└── Container
    ├── Text ("Add Expense")
    ├── Text ("Choose Category")
    ├── Container (Dropdown Box)
    ├── Text ("Amount ($)")
    ├── Container (Input Box)
    ├── Text ("Date")
    ├── Container (Input Box)
    └── Container (Button - "Add Expense")
```


## 2.2. Reusable Widgets

These widgets will be placed in a shared folder (lib/widgets/) and imported into the specific screens that need them.

| Widget Name | Used in Screens | Parameters Needed |
| :--- | :--- | :--- |
| **TopBar** | HomeScreen, ExpenseSummaryScreen, AnalyticsScreen | `title` (String), `subtitle` (String), `onSettingsTap` (VoidCallback) |
| **CategoryProgressCard** | AnalyticsScreen | `categoryName` (String), `spentAmount` (double), `limitAmount` (double), `isOverspent` (bool) |
| **TransactionListTile** | HomeScreen, ExpenseSummaryScreen | `categoryName` (String), `amount` (double), `date` (DateTime) |
| **BottomNavBar** | HomeScreen, ExpenseSummaryScreen, AnalyticsScreen | `currentIndex` (int), `onTap` (Function) |