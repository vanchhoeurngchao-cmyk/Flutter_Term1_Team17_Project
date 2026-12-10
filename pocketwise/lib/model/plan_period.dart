enum PlanPeriod {
  weekly,
  monthly;

  DateTime calculateEndDate(DateTime startDate) {
    if (this == PlanPeriod.weekly) {
      return startDate.add(const Duration(days: 7));
    } else {
      return startDate.add(const Duration(days: 31));
    }
  }
}
