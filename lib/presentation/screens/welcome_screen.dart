import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:food_recipe_app_ui/constants/number_constant.dart';
import 'package:food_recipe_app_ui/constants/string_const.dart';
import 'package:food_recipe_app_ui/core/app_colors.dart';
import 'package:food_recipe_app_ui/core/app_textstyles.dart';
import 'package:food_recipe_app_ui/core/asset_res.dart';
import 'package:food_recipe_app_ui/presentation/widgets/primary_button.dart';
import 'package:food_recipe_app_ui/routing/router.dart';
import 'package:go_router/go_router.dart';

class WelcomeScreen extends StatelessWidget {
  const WelcomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.secondary,
      body: SafeArea(
        child: Padding(
          padding: .fromLTRB(NumberConstant.horizontalPadding, 16, NumberConstant.horizontalPadding, 24),
          child: Column(
            spacing: 24,
            children: [
              Align(
                alignment: .centerRight,
                child: GestureDetector(onTap: () => context.go(NamedRoutes.home.routeName), child: Text(StringConst.later, style: AppTextStyles.later)),
              ),
              Expanded(
                child: Stack(
                  alignment: .center,
                  children: [
                    Positioned.fill(child: SvgPicture.asset(AssetRes.welcomePattern, fit: .cover)),
                    SvgPicture.asset(AssetRes.welcomeIllustration, fit: .contain),
                  ],
                ),
              ),
              Text(StringConst.welcomeHeadline, style: AppTextStyles.heading2, textAlign: .center),
              Column(
                spacing: 16,
                children: [
                  PrimaryButton(label: StringConst.login, onTap: () => context.go(NamedRoutes.home.routeName)),
                  GestureDetector(
                    onTap: () => context.go(NamedRoutes.home.routeName),
                    child: Text(StringConst.createNewAccount, style: AppTextStyles.whiteButton),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
