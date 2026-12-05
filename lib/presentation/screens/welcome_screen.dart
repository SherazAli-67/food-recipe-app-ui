import 'package:flutter/material.dart';
import 'package:food_recipe_app_ui/constants/number_constant.dart';
import 'package:food_recipe_app_ui/constants/string_const.dart';
import 'package:food_recipe_app_ui/core/app_colors.dart';
import 'package:food_recipe_app_ui/core/app_textstyles.dart';
import 'package:food_recipe_app_ui/core/asset_res.dart';
import 'package:food_recipe_app_ui/presentation/widgets/primary_button.dart';
import 'package:food_recipe_app_ui/presentation/widgets/staggered_fade_slide.dart';
import 'package:food_recipe_app_ui/routing/router.dart';
import 'package:go_router/go_router.dart';

class WelcomeScreen extends StatelessWidget {
  const WelcomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: FadeScaleIn(
        child: Container(
          decoration: BoxDecoration(
            image: DecorationImage(image: AssetImage(AssetRes.welcomeBgImg), fit: .contain),
            color: AppColors.secondary,
          ),
          padding: .fromLTRB(NumberConstant.horizontalPadding, 16, NumberConstant.horizontalPadding, 24),
          child: SafeArea(
            child: Column(
              spacing: 24,
              children: [
                StaggeredFadeSlide(
                  delay: Duration.zero,
                  child: Align(
                    alignment: .centerRight,
                    child: GestureDetector(
                      onTap: () => context.go(NamedRoutes.home.routeName),
                      child: Text(StringConst.later, style: AppTextStyles.later),
                    ),
                  ),
                ),
                const Spacer(),
                StaggeredFadeSlide(
                  delay: NumberConstant.staggerStep,
                  child: Text(StringConst.welcomeHeadline, style: AppTextStyles.heading2, textAlign: .center),
                ),
                StaggeredFadeSlide(
                  delay: NumberConstant.staggerStep * 2,
                  child: Column(
                    spacing: 16,
                    children: [
                      PrimaryButton(label: StringConst.login, onTap: () => context.go(NamedRoutes.home.routeName)),
                      GestureDetector(
                        onTap: () => context.go(NamedRoutes.home.routeName),
                        child: Text(StringConst.createNewAccount, style: AppTextStyles.whiteButton),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
