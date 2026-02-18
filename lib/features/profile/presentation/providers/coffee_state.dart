import 'package:coffee_app/features/profile/data/models/coffee_model.dart';

class CoffeeState {
  final String selectedCategory;
  final List<CoffeeModel> coffees;

  CoffeeState({required this.selectedCategory, required this.coffees});

  CoffeeState copyWith({String? selectedCategory, List<CoffeeModel>? coffees}) {
    return CoffeeState(
      selectedCategory: selectedCategory ?? this.selectedCategory,
      coffees: coffees ?? this.coffees,
    );
  }
}
