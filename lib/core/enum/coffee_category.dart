enum CoffeeCategory { hot, cold, jacobs, starbucks }

extension CoffeeCategoryX on CoffeeCategory {
  String get title {
    switch (this) {
      case CoffeeCategory.hot:
        return 'Hot Coffee';
      case CoffeeCategory.cold:
        return 'Cold Coffee';
      case CoffeeCategory.jacobs:
        return 'Jacobs Coffee';
      case CoffeeCategory.starbucks:
        return 'Starbucks Coffee';
    }
  }
}
