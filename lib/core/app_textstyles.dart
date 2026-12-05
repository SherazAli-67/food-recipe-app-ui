import 'package:flutter/material.dart';
import 'package:food_recipe_app_ui/core/app_colors.dart';

class AppTextStyles {
  static const _fontFamily = 'SofiaPro';

  static const heading2 = TextStyle(fontFamily: _fontFamily, fontWeight: .w700, fontSize: 28, height: 1.3, color: AppColors.white);
  static const heading3 = TextStyle(fontFamily: _fontFamily, fontWeight: .w700, fontSize: 24, height: 1.35, color: AppColors.dark);
  static const sectionTitle = TextStyle(fontFamily: _fontFamily, fontWeight: .w700, fontSize: 20, height: 1.3, color: AppColors.dark);
  static const bodyLargeBold = TextStyle(fontFamily: _fontFamily, fontWeight: .w700, fontSize: 18, height: 1.1, color: AppColors.dark);
  static const bodyBold = TextStyle(fontFamily: _fontFamily, fontWeight: .w700, fontSize: 16, height: 1.35, color: AppColors.dark);
  static const bodyMedium = TextStyle(fontFamily: _fontFamily, fontWeight: .w500, fontSize: 16, height: 1.35, color: AppColors.dark);
  static const bodyRegular = TextStyle(fontFamily: _fontFamily, fontWeight: .w400, fontSize: 14, height: 1.45, color: AppColors.dark);
  static const smallBold = TextStyle(fontFamily: _fontFamily, fontWeight: .w700, fontSize: 14, height: 1.3, color: AppColors.secondary);
  static const smallRegular = TextStyle(fontFamily: _fontFamily, fontWeight: .w400, fontSize: 14, height: 1.45, color: AppColors.grey2);
  static const seeAll = TextStyle(fontFamily: _fontFamily, fontWeight: .w700, fontSize: 16, height: 1.35, color: AppColors.secondary);
  static const whiteButton = TextStyle(fontFamily: _fontFamily, fontWeight: .w700, fontSize: 16, height: 1.35, color: AppColors.white);
  static const later = TextStyle(fontFamily: _fontFamily, fontWeight: .w700, fontSize: 18, height: 1.1, color: AppColors.grey4);
  static const greeting = TextStyle(fontFamily: _fontFamily, fontWeight: .w400, fontSize: 14, height: 1.45, color: AppColors.grey1);
  static const placeholder = TextStyle(fontFamily: _fontFamily, fontWeight: .w400, fontSize: 16, height: 1.45, color: AppColors.grey2);
  static const meta = TextStyle(fontFamily: _fontFamily, fontWeight: .w400, fontSize: 14, height: 1.45, color: AppColors.grey1);
}
