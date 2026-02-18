import 'package:coffee_app/core/enum/coffee_category.dart';

class CoffeeEntity {
  final String id;
  final String name;
  final String image;
  final String description;
  final CoffeeCategory category;

  const CoffeeEntity({
    required this.id,
    required this.name,
    required this.image,
    required this.description,
    required this.category,
  });
}
