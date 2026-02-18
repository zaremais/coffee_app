import 'package:coffee_app/features/coffee_app/data/datasources/coffee_local_source.dart';
import 'package:coffee_app/features/coffee_app/domain/repositories/coffee_repository.dart';
import 'package:coffee_app/features/profile/domain/entities/coffee_entity.dart';

class CoffeeRepositoryImpl implements CoffeeRepository {
  final CoffeeLocalSource localSource;

  CoffeeRepositoryImpl(this.localSource);

  @override
  Future<List<CoffeeEntity>> getCoffees() async {
    final models = localSource.getCoffees();
    return models;
  }
}
