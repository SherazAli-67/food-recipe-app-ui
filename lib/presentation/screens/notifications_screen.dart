import 'package:flutter/material.dart';
import 'package:food_recipe_app_ui/constants/number_constant.dart';
import 'package:food_recipe_app_ui/constants/string_const.dart';
import 'package:food_recipe_app_ui/core/app_colors.dart';
import 'package:food_recipe_app_ui/core/app_textstyles.dart';

class NotificationsScreen extends StatelessWidget {
  const NotificationsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.white,
      body: SafeArea(
        child: Padding(
          padding: .fromLTRB(NumberConstant.horizontalPadding, 16, NumberConstant.horizontalPadding, 0),
          child: Column(
            spacing: NumberConstant.itemSpacing,
            children: [
              Align(alignment: .centerLeft, child: Text(StringConst.notifications, style: AppTextStyles.heading3)),
              Expanded(child: Center(child: Text(StringConst.noNotifications, style: AppTextStyles.bodyRegular.copyWith(color: AppColors.grey2)))),
            ],
          ),
        ),
      ),
    );
  }
}
