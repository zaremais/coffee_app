import 'package:animate_do/animate_do.dart';
import 'package:coffee_app/core/utils/app_size.dart';
import 'package:coffee_app/core/widgets/app_scaffold.dart';
import 'package:coffee_app/features/coffee_app/presentation/providers/coffee_filter_notifire.dart';
import 'package:coffee_app/features/coffee_app/presentation/widgets/categories_widget.dart';
import 'package:coffee_app/core/widgets/home_app_bar.dart';
import 'package:coffee_app/features/coffee_app/presentation/widgets/coffee_type_list.dart';
import 'package:coffee_app/features/coffee_app/presentation/widgets/products_list.dart';
import 'package:coffee_app/features/coffee_app/presentation/widgets/title_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class HomeTab extends ConsumerWidget {
  const HomeTab({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(coffeeFilterProvider);
    return FadeInDown(
      child: AppScaffold(
        appBar: HomeAppBar(),
        safeAreaTop: false,
        padding: EdgeInsets.zero,
        body: SingleChildScrollView(
          child: Column(
            children: [
              SizedBox(height: Dimens.largePadding),
              CategoriesWidget(),
              SizedBox(height: Dimens.largePadding),
              Text(
                state.category.toString(),
                style: Theme.of(context).textTheme.titleLarge,
              ),
              SizedBox(height: Dimens.veryLargePadding),
              CoffeeTypesList(),
              SizedBox(height: Dimens.veryLargePadding),

              TitleWidget(
                title: 'Popular products',
                onViewAllButtonPressed: () {},
              ),
              ProductsList(),
              SizedBox(height: Dimens.largePadding),
              TitleWidget(title: 'Top products', onViewAllButtonPressed: () {}),
              ProductsList(),
              SizedBox(height: Dimens.largePadding),
            ],
          ),
        ),
      ),
    );
  }
}
