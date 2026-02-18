import 'package:coffee_app/core/colors/colors.dart';
import 'package:coffee_app/core/utils/app_size.dart';
import 'package:coffee_app/core/utils/gen/assets.gen.dart';
import 'package:coffee_app/core/widgets/app_bordered_icon_button.dart';
import 'package:coffee_app/core/widgets/app_search_bar.dart';
import 'package:coffee_app/features/profile/presentation/widgets/user_profile_widgets.dart';
import 'package:flutter/material.dart';

class HomeAppBar extends StatelessWidget implements PreferredSizeWidget {
  const HomeAppBar({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: CoffeeAppColors.primaryColor,
        borderRadius: BorderRadius.only(
          bottomLeft: Radius.circular(Dimens.corners),
          bottomRight: Radius.circular(Dimens.corners),
        ),
      ),
      child: Column(
        children: [
          AppBar(
            automaticallyImplyLeading: false,
            backgroundColor: CoffeeAppColors.primaryColor,
            actions: [
              AppBorderedIconButton(
                iconPath: Assets.icons.shoppingCart,
                color: Colors.white,
                width: 46,
                height: 46,
              ),
              SizedBox(width: Dimens.largePadding),
              AppBorderedIconButton(
                iconPath: Assets.icons.notification,
                color: Colors.white,
                width: 46,
                height: 46,
              ),
            ],
            title: Row(
              spacing: Dimens.padding,
              children: [
                UserProfileImageWidget(),
                Column(
                  spacing: Dimens.padding,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Hello!',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    Text(
                      'What would you like?',
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(color: Colors.white, fontSize: 14),
                    ),
                  ],
                ),
              ],
            ),
            leadingWidth: 85,
            titleSpacing: Dimens.padding,
            actionsPadding: EdgeInsets.symmetric(
              horizontal: Dimens.largePadding,
            ),
          ),
          Padding(
            padding: EdgeInsets.only(
              top: 25,
              left: Dimens.largePadding,
              right: Dimens.largePadding,
            ),
            child: AppSearchBar(hintText: 'Search in Hot Coffee'),
          ),
        ],
      ),
    );
  }

  @override
  Size get preferredSize => Size.fromHeight(AppBar().preferredSize.height + 98);
}
