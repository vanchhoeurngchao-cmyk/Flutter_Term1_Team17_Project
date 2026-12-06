# 2. APP WIDGETS

## 2.1. Screen Decomposition

Below is the widget breakdown for the PocketWise application, using standard Flutter widgets.

### I. WelcomeScreen

```text
WelcomeScreen
└── Scaffold
    └── Column
        ├── Container
        │   └── Image (Logo)
        ├── Text (PocketWise)
        ├── Text (Tagline)
        ├── Spacer
        ├── Divider
        └── Padding
            └── ElevatedButton (Get Started)
```

### II. HomeScreen
```text
HomeScreen
└── Scaffold
    └── SingleChildScrollView
        ├── Row
        │   ├── CircleAvatar
        │   ├── Column
        │   │   ├── Text 
        │   │   └── Text
        │   └── OutlinedButton (Switch Plan)
        ├── Card (Forecast)
        │   ├── Text (Forecast)
        │   ├── Row
        │   │   ├── Text ($450.00)
        │   │   └── IconButton (Arrow)
        │   ├── Divider
        │   └── Row
        │       ├── Column
        │       │   ├── Text (Income)
        │       │   └── Text ($1000)
        │       └── Column
        │           ├── Text (Expenses)
        │           └── Text ($550)
        ├── Container (Progress Card)
        │   └── Column
        │       ├── Row
        │       │   ├── Text (Left to spend)
        │       │   └── Text ($450 of $1000)
        │       └── LinearProgressIndicator
        ├── Text (Services)
        ├── GridView (3x2)
        │   └── GridButton (Repeated 6 times)
        │       └── Column
        │           ├── Icon
        │           └── Text
        └── SingleChildScrollView (Horizontal)
            └── Row
                └── OutlinedButton (Repeated)
                    └── Row
                        ├── Icon
                        └── Text
```

### III. AccountScreen
```text
AccountScreen
└── Scaffold
    ├── AppBar
    │   ├── leading: IconButton (Back)
    │   └── title: Text (Account & Settings)
    └── Column
        ├── Container (Profile Card)
        │   ├── CircleAvatar
        │   └── Column
        │       ├── Text (User Name)
        │       └── Text (Edit Profile)
        ├── Divider
        ├── Text (Settings)
        ├── Container (Settings Item)
        │   └── Row
        │       ├── Icon
        │       ├── Text (Currency)
        │       └── Row (Text USD($), Icon Arrow)
        ├── Container (Settings Item)
        │   └── Row
        │       ├── Icon
        │       ├── Text (Notifications)
        │       └── Text (OFF)
        └── ElevatedButton (Log Out)
```

### IV. PlanListScreen
```text
PlanListScreen
└── Scaffold
    ├── AppBar
    │   ├── leading: IconButton (Back)
    │   └── title: Text (My Budget Plans)
    └── ListView
        ├── Text (Active Plan)
        ├── Container (Active Plan Card)
        │   └── Row
        │       ├── Column
        │       │   ├── Text (December Budget)
        │       │   └── Text (May 1 - May 31)
        │       └── OutlinedButton (Current)
        ├── Text (Past Plans)
        └── Container (ListView.builder)
            └── Row
                ├── Column
                │   ├── Text (December Budget)
                │   └── Text (May 1 - May 31)
                └── OutlinedButton (View)
```

### V. CreatePlanScreen
```text
CreatePlanScreen
└── Scaffold
    ├── AppBar
    │   ├── leading: IconButton (Back)
    │   └── title: Text (Create new Plan)
    └── SingleChildScrollView
        └── Column
            ├── Text (Plan Name)
            ├── TextFormField (e.g., May Budget)
            ├── Text (Initial Income Amount ($))
            ├── TextFormField (Enter amount)
            ├── Text (Start Date)
            ├── TextFormField (DD/MM/YYYY)
            ├── Text (Select Period)
            ├── Row
            │   ├── Radio (Weekly)
            │   ├── Radio (Fortnight)
            │   └── Radio (Monthly)
            ├── Spacer
            └── ElevatedButton (Create Plan)
```

### VI. AddIncomeScreen
```text
AddIncomeScreen
└── Scaffold
    ├── AppBar
    │   ├── leading: IconButton (Back)
    │   └── title: Text (Add Income)
    └── SingleChildScrollView
        └── Column
            ├── Text (Income Source)
            ├── TextFormField (e.g., Food)
            ├── Text (Amount ($))
            ├── TextFormField (Enter amount)
            ├── Text (Date)
            ├── TextFormField (DD/MM/YYYY)
            ├── Text (Noted)
            ├── TextFormField (e.g., Lunch)
            └── ElevatedButton (Add Income)
```

### VII. AddExpenseScreen
```text
AddExpenseScreen
└── Scaffold
    ├── AppBar
    │   ├── leading: IconButton (Back)
    │   └── title: Text (Add Expense)
    └── SingleChildScrollView
        └── Column
            ├── Text (Select Category)
            ├── TextFormField (e.g., Food)
            ├── Text (Amount ($))
            ├── TextFormField (Enter amount)
            ├── Text (Date)
            ├── TextFormField (DD/MM/YYYY)
            ├── Text (Noted)
            ├── TextFormField (e.g., Lunch)
            └── ElevatedButton (Add Expense)
```

### VIII. CategoryScreen
```text
CategoryScreen
└── Scaffold
    ├── AppBar
    │   ├── leading: IconButton (Back)
    │   └── title: Text (Manage Categories)
    └── Column
        ├── Container (Add New Category Box)
        │   └── Column
        │       ├── Text (Add New Category)
        │       ├── Row
        │       │   ├── TextFormField (e.g., Food)
        │       │   └── TextFormField (e.g., $200.00)
        │       └── ElevatedButton (+ Add)
        ├── Text (Your Categories)
        └── Expanded
            └── ListView
                └── Container (Category Card - Repeated)
                    └── Row
                        ├── Icon
                        ├── Column
                        │   ├── Text (Food)
                        │   └── Text (Planned: $200.00)
                        └── Row
                            ├── OutlinedButton (Edit)
                            └── OutlinedButton (Delete)
```

### IX. HistoryScreen
```text
HistoryScreen
└── Scaffold
    ├── AppBar
    │   ├── leading: IconButton (Back)
    │   └── title: Text (Transaction History)
    └── ListView
        ├── Text (DD/MM/YYYY - Date Header)
        ├── Container (Transaction Card - Repeated)
        │   └── Row
        │       ├── Icon
        │       ├── Column
        │       │   ├── Text (Food)
        │       │   └── Text (Noted: e.g., lunch)
        │       └── Text (-$5.00)
        ├── Text (DD/MM/YYYY - Date Header)
        ├── Container (Transaction Card - Repeated)
        │   └── Row
        │       ├── Icon
        │       ├── Column
        │       │   ├── Text (Food)
        │       │   └── Text (Noted: e.g., lunch)
        │       └── Text (-$5.00)
```

### X. SummaryScreen
```text
SummaryScreen
└── Scaffold
    ├── AppBar
    │   ├── leading: IconButton (Back)
    │   └── title: Text (Summary)
    └── SingleChildScrollView
        └── Column
            ├── Container (Total Overview Box)
            │   └── Column
            │       ├── Row
            │       │   ├── Column
            │       │   │   ├── Text (Total Planned)
            │       │   │   └── Text ($1000)
            │       │   └── Column
            │       │       ├── Text (Total Spent)
            │       │       └── Text ($450)
            │       ├── Divider
            │       ├── Row
            │       │   ├── Text (45% of Planned budget used)
            │       │   └── Text ($450 of $1000)
            │       └── LinearProgressIndicator
            ├── Container (Remaining Box)
            │   └── Row
            │       ├── Text (Remaining)
            │       └── Text ($450.00)
            ├── Text (Cost Breakdown)
            └── ListView (shrinkWrap: true, physics: NeverScrollableScrollPhysics)
                └── Container (Cost Breakdown Card - Repeated)
                    └── Row
                        ├── Icon
                        ├── Column
                        │   ├── Text (Food)
                        │   └── Text (Planned: $100.00)
                        └── Text ($5.00)
```


## 2.2. Reusable Widgets

These widgets will be placed in a shared folder (lib/widgets/) and imported into the specific screens that need them.

| Widget Name | Used in Screens | Parameters Needed |
| :--- | :--- | :--- |
| **PrimaryButton** | WelcomeScreen, CreatePlanScreen, AddIncomeScreen, AddExpenseScreen, CategoryScreen, AccountScreen | `label` (String), `onPressed` (VoidCallback) |
| **CustomTextField** | CreatePlanScreen, AddExpenseScreen, AddIncomeScreen, CategoryScreen | `label` (String), `hintText` (String), `controller` (TextEditingController), `keyboardType` (TextInputType) |
| **GridButton** | HomeScreen | `icon` (IconData), `label` (String), `onTap` (VoidCallback) |
| **PillButton** | HomeScreen | `icon` (IconData), `label` (String), `onTap` (VoidCallback) |
| **PlanCard** | PlanListScreen | `title` (String), `date` (String), `buttonLabel` (String), `onPressed` (VoidCallback) |
| **ListItemCard** | CategoryScreen, HistoryScreen, SummaryScreen, AccountScreen | `icon` (IconData), `title` (String), `subtitle` (String), `trailing` (Widget) |
| **AppCard** | HomeScreen, SummaryScreen | `child` (Widget) |
| **CustomMessageBox** | CreatePlanScreen, AddIncomeScreen, CategoryScreen, AddExpenseScreen | `message` (String), `isError` (bool) |