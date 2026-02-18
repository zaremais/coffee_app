import 'package:coffee_app/features/profile/presentation/providers/coffee_state.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class CoffeeNotifier extends StateNotifier<CoffeeState> {
  CoffeeNotifier() : super(CoffeeState(selectedCategory: '', coffees: []));

  void filter(String category) {
    state = state.copyWith(selectedCategory: category, coffees: []);
  }
}
