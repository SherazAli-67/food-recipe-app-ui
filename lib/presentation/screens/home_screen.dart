import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:food_recipe_app_ui/constants/number_constant.dart';
import 'package:food_recipe_app_ui/constants/string_const.dart';
import 'package:food_recipe_app_ui/core/app_colors.dart';
import 'package:food_recipe_app_ui/core/app_data.dart';
import 'package:food_recipe_app_ui/core/app_textstyles.dart';
import 'package:food_recipe_app_ui/core/asset_res.dart';
import 'package:food_recipe_app_ui/presentation/providers/home_provider.dart';
import 'package:food_recipe_app_ui/presentation/widgets/category_chip_list.dart';
import 'package:food_recipe_app_ui/presentation/widgets/featured_recipe_card.dart';
import 'package:food_recipe_app_ui/presentation/widgets/popular_recipe_card.dart';
import 'package:food_recipe_app_ui/presentation/widgets/section_header.dart';
import 'package:food_recipe_app_ui/presentation/widgets/staggered_fade_slide.dart';
import 'package:food_recipe_app_ui/routing/router.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(create: (_) => HomeProvider(), child: const _HomeView());
  }
}

class _HomeView extends StatelessWidget {
  const _HomeView();

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<HomeProvider>();
    return Scaffold(
      backgroundColor: AppColors.white,
      body: SafeArea(
        child: Column(
          spacing: NumberConstant.sectionSpacing,
          children: [
            StaggeredFadeSlide(delay: Duration.zero, child: _buildHeader()),
            Expanded(
              child: SingleChildScrollView(
                padding: .only(bottom: 16),
                child: Column(
                  crossAxisAlignment: .start,
                  children: [
                    StaggeredFadeSlide(
                      delay: NumberConstant.staggerStep,
                      child: _buildPaddedWidget(
                        child: Column(
                          crossAxisAlignment: .start,
                          spacing: NumberConstant.itemSpacing,
                          children: [
                            Text(StringConst.featured, style: AppTextStyles.sectionTitle),
                            SizedBox(
                              height: NumberConstant.featuredCardHeight,
                              child: ListView.separated(
                                scrollDirection: .horizontal,
                                itemCount: AppData.featuredRecipes.length,
                                separatorBuilder: (_, _) => const SizedBox(width: NumberConstant.cardGap),
                                itemBuilder: (ctx, i) {
                                  final recipe = AppData.featuredRecipes[i];
                                  return FeaturedRecipeCard(
                                    recipe: recipe,
                                    onTap: () => context.push('${NamedRoutes.recipeDetail.routeName}/${recipe.id}'),
                                  );
                                },
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                    StaggeredFadeSlide(
                      delay: NumberConstant.staggerStep * 2,
                      child: Column(
                        spacing: NumberConstant.itemSpacing,
                        children: [
                          _buildPaddedWidget(child: SectionHeader(title: StringConst.category)),
                          Padding(
                            padding: const .only(left: NumberConstant.horizontalPadding, bottom: 16),
                            child: CategoryChipList(
                              categories: AppData.categories,
                              selectedIndex: provider.selectedCategoryIndex,
                              onSelected: (i) => context.read<HomeProvider>().selectCategory(i),
                            ),
                          ),
                        ],
                      ),
                    ),
                    StaggeredFadeSlide(
                      delay: NumberConstant.staggerStep * 3,
                      child: _buildPaddedWidget(
                        child: Column(
                          spacing: NumberConstant.itemSpacing,
                          children: [
                            SectionHeader(title: StringConst.popularRecipes),
                            SizedBox(
                              height: NumberConstant.popularCardHeight,
                              child: ListView.separated(
                                scrollDirection: .horizontal,
                                itemCount: AppData.popularRecipes.length,
                                separatorBuilder: (_, _) => const SizedBox(width: NumberConstant.cardGap),
                                itemBuilder: (ctx, i) {
                                  final recipe = AppData.popularRecipes[i];
                                  return PopularRecipeCard(
                                    recipe: recipe,
                                    onTap: () => context.push('${NamedRoutes.recipeDetail.routeName}/${recipe.id}'),
                                  );
                                },
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildHeader() {
    return _buildPaddedWidget(
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: .start,
              spacing: 4,
              children: [
                Row(
                  spacing: 4,
                  children: [
                    SvgPicture.asset(AssetRes.icSun),
                    Text(StringConst.goodMorning, style: AppTextStyles.greeting),
                  ],
                ),
                Text(AppData.userProfile.name, style: AppTextStyles.heading3),
              ],
            ),
          ),
          Padding(padding: .all(8), child: SvgPicture.asset(AssetRes.icCart, colorFilter: .mode(AppColors.dark, .srcIn))),
        ],
      ),
    );
  }

  Widget _buildPaddedWidget({required Widget child}) {
    return Padding(
      padding: .fromLTRB(NumberConstant.horizontalPadding, 16, NumberConstant.horizontalPadding, 0),
      child: child,
    );
  }
}
