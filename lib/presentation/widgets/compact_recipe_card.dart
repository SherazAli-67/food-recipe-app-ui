import 'package:flutter/material.dart';
import 'package:food_recipe_app_ui/constants/number_constant.dart';
import 'package:food_recipe_app_ui/core/app_colors.dart';
import 'package:food_recipe_app_ui/core/app_textstyles.dart';
import 'package:food_recipe_app_ui/core/models/recipe_model.dart';

class CompactRecipeCard extends StatelessWidget {
  final RecipeModel recipe;
  final VoidCallback? onTap;

  const CompactRecipeCard({super.key, required this.recipe, this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: NumberConstant.compactCardWidth,
        height: NumberConstant.compactCardHeight,
        decoration: BoxDecoration(
          color: AppColors.white,
          borderRadius: .circular(NumberConstant.cardRadius),
          border: .all(color: AppColors.cardBorder),
          boxShadow: [BoxShadow(color: AppColors.cardShadow, blurRadius: 16, offset: Offset(0, 2))],
        ),
        padding: .all(8),
        child: Column(
          spacing: 8,
          children: [
            Expanded(child: ClipRRect(borderRadius: .circular(NumberConstant.cardRadius), child: Image.asset(recipe.image, width: double.infinity, fit: .cover))),
            Text(recipe.title, style: AppTextStyles.bodyRegular, maxLines: 1, overflow: .ellipsis),
          ],
        ),
      ),
    );
  }
}
