import 'package:flutter/material.dart';
import 'package:food_recipe_app_ui/constants/string_const.dart';
import 'package:food_recipe_app_ui/core/app_textstyles.dart';

class SectionHeader extends StatelessWidget {
  final String title;
  final String actionLabel;
  final VoidCallback? onAction;

  const SectionHeader({super.key, required this.title, this.actionLabel = StringConst.seeAll, this.onAction});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(child: Text(title, style: AppTextStyles.sectionTitle)),
        GestureDetector(onTap: onAction, child: Text(actionLabel, style: actionLabel == StringConst.seeAll ? AppTextStyles.smallBold : AppTextStyles.seeAll)),
      ],
    );
  }
}
