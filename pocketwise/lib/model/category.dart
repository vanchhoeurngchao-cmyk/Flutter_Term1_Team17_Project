class Category {
  final String id;
  final String name;

  Category({required this.id, required this.name});
}

class CategoryLimit {
  final Category category;
  double limit;

  CategoryLimit({required this.category, required this.limit});

  bool isOverspent(double spent) {
    return spent > limit;
  }

  double getRemaining(double spent) {
    return limit - spent;
  }
}
