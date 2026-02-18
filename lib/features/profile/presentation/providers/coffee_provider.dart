import 'package:coffee_app/features/profile/presentation/providers/coffee_notifire.dart';
import 'package:coffee_app/features/profile/presentation/providers/coffee_state.dart';
import 'package:riverpod/riverpod.dart';

final coffeeProvider = StateNotifierProvider<CoffeeNotifier, CoffeeState>((
  ref,
) {
  return CoffeeNotifier();
});
