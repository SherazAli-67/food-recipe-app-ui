import 'package:flutter/material.dart';
import 'package:food_recipe_app_ui/core/app_colors.dart';
import 'package:food_recipe_app_ui/core/app_textstyles.dart';
import 'package:food_recipe_app_ui/constants/number_constant.dart';

class PrimaryButton extends StatelessWidget {
  final String label;
  final VoidCallback onTap;
  final Color backgroundColor;
  final Color textColor;

  const PrimaryButton({super.key, required this.label, required this.onTap, this.backgroundColor = AppColors.primary, this.textColor = AppColors.white});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: double.infinity,
        decoration: BoxDecoration(color: backgroundColor, borderRadius: .circular(NumberConstant.buttonRadius)),
        padding: .symmetric(vertical: 16),
        alignment: .center,
        child: Text(label, style: AppTextStyles.whiteButton.copyWith(color: textColor)),
      ),
    );
  }
}
