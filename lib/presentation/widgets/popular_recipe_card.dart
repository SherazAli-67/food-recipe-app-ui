import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:food_recipe_app_ui/constants/number_constant.dart';
import 'package:food_recipe_app_ui/core/app_colors.dart';
import 'package:food_recipe_app_ui/core/app_textstyles.dart';
import 'package:food_recipe_app_ui/core/asset_res.dart';
import 'package:food_recipe_app_ui/core/models/recipe_model.dart';

class PopularRecipeCard extends StatelessWidget {
  final RecipeModel recipe;
  final VoidCallback? onTap;

  const PopularRecipeCard({super.key, required this.recipe, this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: NumberConstant.popularCardWidth,
        decoration: BoxDecoration(
          color: AppColors.white,
          borderRadius: .circular(NumberConstant.cardRadius),
          border: .all(color: AppColors.cardBorder),
          boxShadow: [BoxShadow(color: AppColors.cardShadow, blurRadius: 16, offset: Offset(0, 2))],
        ),
        child: Column(
          crossAxisAlignment: .start,
          spacing: 8,
          children: [
            Stack(
              children: [
                ClipRRect(
                  borderRadius: .vertical(top: .circular(NumberConstant.cardRadius)),
                  child: Image.asset(recipe.image, height: 140, width: NumberConstant.popularCardWidth, fit: .cover),
                ),
                Positioned(
                  top: 12,
                  right: 12,
                  child: Container(
                    decoration: BoxDecoration(color: AppColors.white, borderRadius: .circular(10), boxShadow: [BoxShadow(color: AppColors.cardShadow, blurRadius: 16, offset: Offset(0, 2))]),
                    padding: .all(8),
                    child: SvgPicture.asset(recipe.isFavorite ? AssetRes.icHeartFilled : AssetRes.icHeart, colorFilter: .mode(AppColors.secondary, .srcIn)),
                  ),
                ),
              ],
            ),
            Padding(
              padding: .fromLTRB(12, 0, 12, 12),
              child: Column(
                crossAxisAlignment: .start,
                spacing: 8,
                children: [
                  Text(recipe.title, style: AppTextStyles.bodyBold, maxLines: 2, overflow: .ellipsis),
                  Row(
                    spacing: 4,
                    children: [
                      Flexible(child: Text('${recipe.kcal} Kcal', style: AppTextStyles.smallRegular.copyWith(color: AppColors.secondary), overflow: .ellipsis)),
                      SvgPicture.asset(AssetRes.icTime, colorFilter: .mode(AppColors.grey2, .srcIn)),
                      Text('${recipe.minutes} Min', style: AppTextStyles.smallRegular),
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
