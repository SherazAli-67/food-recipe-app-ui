import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:food_recipe_app_ui/constants/number_constant.dart';
import 'package:food_recipe_app_ui/core/app_colors.dart';
import 'package:food_recipe_app_ui/core/app_textstyles.dart';
import 'package:food_recipe_app_ui/core/asset_res.dart';
import 'package:food_recipe_app_ui/core/models/recipe_model.dart';

class FavoriteRecipeCard extends StatelessWidget {
  final RecipeModel recipe;
  final VoidCallback? onTap;

  const FavoriteRecipeCard({super.key, required this.recipe, this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        decoration: BoxDecoration(
          color: AppColors.white,
          borderRadius: .circular(NumberConstant.cardRadius),
          border: .all(color: AppColors.cardBorder),
          boxShadow: [BoxShadow(color: AppColors.cardShadow, blurRadius: 16, offset: Offset(0, 2))],
        ),
        padding: .all(12),
        child: Column(
          crossAxisAlignment: .start,
          spacing: 8,
          children: [
            Stack(
              children: [
                ClipRRect(borderRadius: .circular(12), child: Image.asset(recipe.image, height: 88, width: double.infinity, fit: .cover)),
                Positioned(
                  top: 8,
                  right: 8,
                  child: Container(
                    decoration: BoxDecoration(color: AppColors.white, borderRadius: .circular(10)),
                    padding: .all(8),
                    child: SvgPicture.asset(AssetRes.icHeartFilled, colorFilter: .mode(AppColors.secondary, .srcIn)),
                  ),
                ),
              ],
            ),
            Text(recipe.title, style: AppTextStyles.bodyBold, maxLines: 2, overflow: .ellipsis),
            Row(
              spacing: 6,
              children: [
                CircleAvatar(radius: 10, backgroundImage: AssetImage(recipe.creator.image)),
                Expanded(child: Text(recipe.creator.name, style: AppTextStyles.smallRegular, overflow: .ellipsis)),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
