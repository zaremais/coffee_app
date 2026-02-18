import 'package:coffee_app/core/enum/coffee_category.dart';

class CoffeeFilterState {
  final CoffeeCategory category;
  final String search;

  const CoffeeFilterState({required this.category, required this.search});

  CoffeeFilterState copyWith({
    String? selectedCategory,
    CoffeeCategory? category,
    String? search,
  }) {
    return CoffeeFilterState(
      category: category ?? this.category,
      search: search ?? this.search,
    );
  }
}
