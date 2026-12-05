import 'package:flutter/material.dart';
import 'package:food_recipe_app_ui/constants/number_constant.dart';
import 'package:food_recipe_app_ui/core/app_colors.dart';
import 'package:food_recipe_app_ui/core/app_textstyles.dart';
import 'package:food_recipe_app_ui/core/models/category_model.dart';

class CategoryChipList extends StatelessWidget {
  final List<CategoryModel> categories;
  final int selectedIndex;
  final ValueChanged<int> onSelected;

  const CategoryChipList({super.key, required this.categories, required this.selectedIndex, required this.onSelected});

  @override
  Widget build(BuildContext context) {
    final reduceMotion = MediaQuery.disableAnimationsOf(context);
    final duration = reduceMotion ? Duration.zero : NumberConstant.motionFast;
    return SizedBox(
      height: 41,
      child: ListView.separated(
        scrollDirection: .horizontal,
        itemCount: categories.length,
        separatorBuilder: (_, _) => const SizedBox(width: NumberConstant.itemSpacing),
        itemBuilder: (ctx, i) {
          final selected = i == selectedIndex;
          return GestureDetector(
            onTap: () => onSelected(i),
            child: AnimatedContainer(
              duration: duration,
              curve: Curves.easeOutCubic,
              decoration: BoxDecoration(
                color: selected ? AppColors.secondary : AppColors.chipBg,
                borderRadius: .circular(NumberConstant.chipRadius),
              ),
              padding: .symmetric(horizontal: 24, vertical: 9),
              child: AnimatedDefaultTextStyle(
                duration: duration,
                curve: Curves.easeOutCubic,
                style: AppTextStyles.bodyRegular.copyWith(color: selected ? AppColors.white : AppColors.dark),
                child: Text(categories[i].name),
              ),
            ),
          );
        },
      ),
    );
  }
}
