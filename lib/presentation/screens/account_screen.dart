import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:food_recipe_app_ui/constants/number_constant.dart';
import 'package:food_recipe_app_ui/constants/string_const.dart';
import 'package:food_recipe_app_ui/core/app_colors.dart';
import 'package:food_recipe_app_ui/core/app_data.dart';
import 'package:food_recipe_app_ui/core/app_textstyles.dart';
import 'package:food_recipe_app_ui/core/asset_res.dart';
import 'package:food_recipe_app_ui/presentation/widgets/favorite_recipe_card.dart';
import 'package:food_recipe_app_ui/presentation/widgets/section_header.dart';
import 'package:food_recipe_app_ui/routing/router.dart';
import 'package:go_router/go_router.dart';

class AccountScreen extends StatelessWidget {
  const AccountScreen({super.key});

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
              Row(
                children: [
                  Expanded(child: Text(StringConst.account, style: AppTextStyles.heading3)),
                  Padding(padding: .all(4), child: SvgPicture.asset(AssetRes.icSettings, colorFilter: .mode(AppColors.dark, .srcIn))),
                ],
              ),
              _buildProfileCard(),
              SectionHeader(title: StringConst.myFavorites),
              Expanded(
                child: GridView.builder(
                  padding: .only(bottom: 16),
                  gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(crossAxisCount: 2, crossAxisSpacing: NumberConstant.cardGap, mainAxisSpacing: NumberConstant.cardGap, childAspectRatio: 0.72),
                  itemCount: AppData.favoriteRecipes.length,
                  itemBuilder: (ctx, i) {
                    final recipe = AppData.favoriteRecipes[i];
                    return FavoriteRecipeCard(recipe: recipe, onTap: () => context.push('${NamedRoutes.recipeDetail.routeName}/${recipe.id}'));
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildProfileCard() {
    final user = AppData.userProfile;
    return Container(
      decoration: BoxDecoration(color: AppColors.white, borderRadius: .circular(NumberConstant.cardRadius), boxShadow: [BoxShadow(color: AppColors.cardShadow, blurRadius: 16, offset: Offset(0, 2))]),
      padding: .all(16),
      child: Row(
        spacing: 16,
        children: [
          CircleAvatar(radius: 24, backgroundImage: AssetImage(user.image)),
          Expanded(
            child: Column(
              crossAxisAlignment: .start,
              spacing: 4,
              children: [
                Text(user.name, style: AppTextStyles.bodyLargeBold),
                Text(user.role, style: AppTextStyles.smallRegular.copyWith(color: AppColors.grey1)),
              ],
            ),
          ),
          Container(
            decoration: BoxDecoration(color: AppColors.primary, borderRadius: .circular(8)),
            padding: .all(6),
            child: SvgPicture.asset(AssetRes.icArrowRightSm, colorFilter: .mode(AppColors.white, .srcIn)),
          ),
        ],
      ),
    );
  }
}
