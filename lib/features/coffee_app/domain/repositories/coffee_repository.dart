import 'package:coffee_app/features/profile/domain/entities/coffee_entity.dart';

abstract class CoffeeRepository {
  Future<List<CoffeeEntity>> getCoffees();
}
