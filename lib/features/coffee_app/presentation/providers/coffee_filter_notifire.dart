import 'package:coffee_app/core/enum/coffee_category.dart';
import 'package:coffee_app/features/coffee_app/data/datasources/coffee_local_source.dart';
import 'package:coffee_app/features/coffee_app/data/repositories/coffee_repository_impl.dart';
import 'package:coffee_app/features/coffee_app/domain/repositories/coffee_repository.dart';
import 'package:coffee_app/features/coffee_app/domain/usecases/get_coffee_use_case.dart';
import 'package:coffee_app/features/coffee_app/presentation/providers/coffe_filter_state.dart';
import 'package:coffee_app/features/profile/domain/entities/coffee_entity.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class CoffeeFilterNotifier extends StateNotifier<CoffeeFilterState> {
  CoffeeFilterNotifier()
    : super(CoffeeFilterState(category: CoffeeCategory.hot, search: ''));

  void selectCategory(CoffeeCategory category) {
    state = state.copyWith(category: category);
  }

  void searchCoffee(String value) {
    state = state.copyWith(search: value);
  }
}

final coffeeRepositoryProvider = Provider<CoffeeRepository>((ref) {
  return CoffeeRepositoryImpl(CoffeeLocalSource());
});

final getCoffeesUseCaseProvider = Provider<GetCoffeeUseCase>((ref) {
  return GetCoffeeUseCase(repository: ref.read(coffeeRepositoryProvider));
});

final coffeeListProvider = FutureProvider<List<CoffeeEntity>>((ref) {
  return ref.read(getCoffeesUseCaseProvider).call();
});

final coffeeFilterProvider =
    StateNotifierProvider<CoffeeFilterNotifier, CoffeeFilterState>(
      (ref) => CoffeeFilterNotifier(),
    );

final filteredCoffeeProvider = Provider<List<CoffeeEntity>>((ref) {
  final asyncCoffees = ref.watch(coffeeListProvider);
  final filter = ref.watch(coffeeFilterProvider);

  return asyncCoffees.maybeWhen(
    data: (coffees) {
      return coffees.where((coffee) {
        final matchCategory = coffee.category == filter.category;
        final matchSearch = coffee.name.toLowerCase().contains(
          filter.search.toLowerCase(),
        );

        return matchCategory && matchSearch;
      }).toList();
    },
    orElse: () => [],
  );
});
