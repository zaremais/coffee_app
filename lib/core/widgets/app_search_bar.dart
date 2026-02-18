import 'package:coffee_app/core/colors/colors.dart';
import 'package:coffee_app/core/utils/app_size.dart';
import 'package:coffee_app/core/utils/gen/assets.gen.dart';
import 'package:coffee_app/core/widgets/app_svg_viewer.dart';
import 'package:flutter/material.dart';

class AppSearchBar extends StatelessWidget {
  final String hintText;
  const AppSearchBar({super.key, required this.hintText});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 50,
      decoration: BoxDecoration(
        color: CoffeeAppColors.secondaryColor,
        borderRadius: BorderRadius.circular(Dimens.corners),
      ),
      child: Padding(
        padding: const EdgeInsets.only(top: Dimens.smallPadding),
        child: TextFormField(
          decoration: InputDecoration(
            border: InputBorder.none,
            focusedBorder: InputBorder.none,
            enabledBorder: InputBorder.none,
            errorBorder: InputBorder.none,
            disabledBorder: InputBorder.none,
            hintText: hintText,
            hintStyle: TextStyle(color: Colors.white, fontSize: 13),
            prefixIcon: Padding(
              padding: const EdgeInsets.only(
                left: Dimens.mediumPadding,
                right: Dimens.mediumPadding,
                bottom: Dimens.smallPadding,
              ),
              child: AppSvgViewer(
                Assets.icons.searchNormal1,
                color: Colors.white,
              ),
            ),
          ),
        ),
      ),
    );
  }
}
