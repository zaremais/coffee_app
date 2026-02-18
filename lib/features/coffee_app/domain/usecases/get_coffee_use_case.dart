import 'package:coffee_app/features/coffee_app/domain/repositories/coffee_repository.dart';
import 'package:coffee_app/features/profile/domain/entities/coffee_entity.dart';

class GetCoffeeUseCase {
  final CoffeeRepository _repository;

  GetCoffeeUseCase({required CoffeeRepository repository})
    : _repository = repository;
  Future<List<CoffeeEntity>> call() {
    return _repository.getCoffees();
  }
}
