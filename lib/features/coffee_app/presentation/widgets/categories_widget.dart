import 'package:coffee_app/core/enum/coffee_category.dart';
import 'package:coffee_app/core/utils/app_size.dart';
import 'package:coffee_app/features/coffee_app/presentation/providers/coffee_filter_notifire.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/colors/colors.dart';

class CategoriesWidget extends ConsumerWidget {
  const CategoriesWidget({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(coffeeFilterProvider);
    final notifier = ref.read(coffeeFilterProvider.notifier);

    final categories = {
      'Hot Coffee': CoffeeCategory.hot,
      'Cold Coffee': CoffeeCategory.cold,
      'Jacobs Coffee': CoffeeCategory.jacobs,
      'Starbucks Coffee': CoffeeCategory.starbucks,
    };

    return SizedBox(
      height: 34,
      child: ListView(
        scrollDirection: Axis.horizontal,
        children: categories.entries.map((entry) {
          final selected = state.category == entry.value;

          return Padding(
            padding: const EdgeInsets.only(left: 8),
            child: InkWell(
              onTap: () => notifier.selectCategory(entry.value),
              borderRadius: BorderRadius.circular(Dimens.corners),
              child: Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: Dimens.largePadding,
                ),
                decoration: BoxDecoration(
                  color: selected
                      ? CoffeeAppColors.secondaryColor
                      : Theme.of(context).scaffoldBackgroundColor,
                  borderRadius: BorderRadius.circular(Dimens.corners),
                ),
                child: Center(
                  child: Text(
                    entry.key,
                    style: TextStyle(
                      color: selected
                          ? Colors.white
                          : CoffeeAppColors.secondaryColor,
                    ),
                  ),
                ),
              ),
            ),
          );
        }).toList(),
      ),
    );
  }
}

// class CategoriesWidget extends ConsumerWidget {
//   const CategoriesWidget({super.key});

//   @override
//   Widget build(BuildContext context, WidgetRef ref) {
//     final state = ref.watch(coffeeFilterProvider);
//     final notifier = ref.read(coffeeFilterProvider.notifier);

//     final List<String> categories = [
//       'Hot Coffee',
//       'Cold Coffee',
//       'Jacobs Coffee',
//       'Starbucks Coffee',
//     ];

//     final categoryMap = {
//       'Hot Coffee': CoffeeCategory.hot,
//       'Cold Coffee': CoffeeCategory.cold,
//       'Jacobs Coffee': CoffeeCategory.jacobs,
//       'Starbucks Coffee': CoffeeCategory.starbucks,
//     };

//     return SizedBox(
//       height: 34,
//       child: ListView.builder(
//         itemCount: categories.length,
//         scrollDirection: Axis.horizontal,
//         itemBuilder: (context, index) {
//           final cat = categories[index];
//           final selected = cat == state.search;

//           return Padding(
//             padding: EdgeInsets.only(left: index == 0 ? 16 : 8),
//             child: InkWell(
//               onTap: () => notifier.selectCategory(categoryMap[cat]!),
//               borderRadius: BorderRadius.circular(Dimens.corners),
//               child: Container(
//                 padding: const EdgeInsets.symmetric(
//                   horizontal: Dimens.largePadding,
//                 ),
//                 decoration: BoxDecoration(
//                   color: selected
//                       ? CoffeeAppColors.secondaryColor
//                       : Theme.of(context).scaffoldBackgroundColor,
//                   borderRadius: BorderRadius.circular(Dimens.corners),
//                   border: Border.all(
//                     color: selected
//                         ? CoffeeAppColors.secondaryColor
//                         : Colors.white,
//                   ),
//                 ),
//                 child: Center(
//                   child: Text(
//                     cat,
//                     style: TextStyle(
//                       color: selected
//                           ? Colors.white
//                           : CoffeeAppColors.secondaryColor,
//                     ),
//                   ),
//                 ),
//               ),
//             ),
//           );
//         },
//       ),
//     );
//   }
// }
