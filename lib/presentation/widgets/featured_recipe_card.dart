import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:food_recipe_app_ui/constants/number_constant.dart';
import 'package:food_recipe_app_ui/core/app_colors.dart';
import 'package:food_recipe_app_ui/core/app_textstyles.dart';
import 'package:food_recipe_app_ui/core/asset_res.dart';
import 'package:food_recipe_app_ui/core/models/recipe_model.dart';

class FeaturedRecipeCard extends StatelessWidget {
  final RecipeModel recipe;
  final VoidCallback? onTap;

  const FeaturedRecipeCard({super.key, required this.recipe, this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: NumberConstant.featuredCardWidth,
        height: NumberConstant.featuredCardHeight,
        decoration: BoxDecoration(color: AppColors.secondary, borderRadius: .circular(NumberConstant.cardRadius),),
        clipBehavior: .antiAlias,
        child: Stack(
          children: [
            //AssetRes.featuredBannerBg
            SvgPicture.asset(AssetRes.featuredBannerBg),
            Positioned(right: -20, top: 0, child: Image.asset(recipe.image, width: 160, height: 140, fit: .contain)),
            Padding(
              padding: .all(16),
              child: Column(
                crossAxisAlignment: .start,
                mainAxisAlignment: .end,
                spacing: 12,
                children: [
                  //recipe.title
                  Text(recipe.title, style: AppTextStyles.bodyBold.copyWith(color: AppColors.white), maxLines: 3, overflow: .ellipsis),
                  Row(
                    spacing: 8,
                    children: [
                      CircleAvatar(radius: 10, backgroundImage: AssetImage(recipe.creator.image)),
                      //recipe.creator.name
                      Expanded(child: Text(recipe.creator.name, style: AppTextStyles.smallRegular.copyWith(color: AppColors.white), overflow: .ellipsis)),
                      //icTimeLight,
                      SvgPicture.asset(AssetRes.icTimeLight),
                      //
                      Text('${recipe.minutes} Min', style: AppTextStyles.smallRegular.copyWith(color: AppColors.white)),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
