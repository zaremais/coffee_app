import 'package:coffee_app/core/enum/coffee_category.dart';
import 'package:coffee_app/features/profile/data/models/coffee_model.dart';

class CoffeeLocalSource {
  List<CoffeeModel> getCoffees() {
    return [
      CoffeeModel(
        id: '1',
        name: "Espresso",
        category: CoffeeCategory.hot,
        image: "assets/images/coffee1.png",
        description: "Strong and bold coffee",
      ),
      CoffeeModel(
        id: '2',
        name: "Latte",
        category: CoffeeCategory.starbucks,
        image: "assets/images/coffee2.png",
        description: "Smooth and milky",
      ),
      CoffeeModel(
        id: '3',
        name: "Iced Coffee",
        category: CoffeeCategory.cold,
        image: "assets/images/coffee3.png",
        description: "Refreshing cold coffee",
      ),
      CoffeeModel(
        id: '4',
        name: "Jacobs Classic",
        category: CoffeeCategory.jacobs,
        image: "assets/images/coffee.png",
        description: "Rich Jacobs aroma",
      ),
    ];
  }
}
