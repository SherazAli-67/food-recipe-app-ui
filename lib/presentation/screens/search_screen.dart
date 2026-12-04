import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:food_recipe_app_ui/constants/number_constant.dart';
import 'package:food_recipe_app_ui/constants/string_const.dart';
import 'package:food_recipe_app_ui/core/app_colors.dart';
import 'package:food_recipe_app_ui/core/app_data.dart';
import 'package:food_recipe_app_ui/core/app_textstyles.dart';
import 'package:food_recipe_app_ui/core/asset_res.dart';
import 'package:food_recipe_app_ui/presentation/providers/search_provider.dart';
import 'package:food_recipe_app_ui/presentation/widgets/category_chip_list.dart';
import 'package:food_recipe_app_ui/presentation/widgets/compact_recipe_card.dart';
import 'package:food_recipe_app_ui/presentation/widgets/editor_choice_card.dart';
import 'package:food_recipe_app_ui/presentation/widgets/section_header.dart';
import 'package:food_recipe_app_ui/routing/router.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';

class SearchScreen extends StatelessWidget {
  const SearchScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(create: (_) => SearchProvider(), child: const _SearchView());
  }
}

class _SearchView extends StatelessWidget {
  const _SearchView();

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<SearchProvider>();
    return Scaffold(
      backgroundColor: AppColors.white,
      body: SafeArea(
        child: Padding(
          padding: .fromLTRB(NumberConstant.horizontalPadding, 16, NumberConstant.horizontalPadding, 0),
          child: Column(
            spacing: NumberConstant.itemSpacing,
            children: [
              _buildTopBar(context),
              _buildSearchField(context),
              CategoryChipList(categories: AppData.categories, selectedIndex: provider.selectedCategoryIndex, onSelected: (i) => context.read<SearchProvider>().selectCategory(i)),
              Expanded(
                child: SingleChildScrollView(
                  padding: .only(bottom: 16),
                  child: Column(
                    spacing: NumberConstant.sectionSpacing,
                    children: [
                      Column(
                        spacing: NumberConstant.itemSpacing,
                        children: [
                          SectionHeader(title: StringConst.popularRecipes, actionLabel: StringConst.viewAll),
                          SizedBox(
                            height: NumberConstant.compactCardHeight,
                            child: ListView.separated(
                              scrollDirection: .horizontal,
                              itemCount: AppData.compactRecipes.length,
                              separatorBuilder: (_, _) => const SizedBox(width: NumberConstant.cardGap),
                              itemBuilder: (ctx, i) {
                                final recipe = AppData.compactRecipes[i];
                                return CompactRecipeCard(recipe: recipe, onTap: () => context.push('${NamedRoutes.recipeDetail.routeName}/${recipe.id}'));
                              },
                            ),
                          ),
                        ],
                      ),
                      Column(
                        spacing: NumberConstant.itemSpacing,
                        children: [
                          SectionHeader(title: StringConst.editorsChoice, actionLabel: StringConst.viewAll),
                          ...AppData.editorChoiceRecipes.map((recipe) => EditorChoiceCard(recipe: recipe, onTap: () => context.push('${NamedRoutes.recipeDetail.routeName}/${recipe.id}'))),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildTopBar(BuildContext context) {
    return Row(
      children: [
        GestureDetector(
          onTap: () => context.go(NamedRoutes.home.routeName),
          child: Padding(padding: .all(4), child: SvgPicture.asset(AssetRes.icArrowLeft, colorFilter: .mode(AppColors.dark, .srcIn))),
        ),
        Expanded(child: Text(StringConst.search, style: AppTextStyles.heading3, textAlign: .center)),
        const SizedBox(width: 32),
      ],
    );
  }

  Widget _buildSearchField(BuildContext context) {
    return Container(
      height: NumberConstant.searchFieldHeight,
      decoration: BoxDecoration(color: AppColors.white, borderRadius: .circular(NumberConstant.cardRadius), border: .all(color: AppColors.grey4, width: 2)),
      padding: .symmetric(horizontal: 16),
      child: Row(
        spacing: 16,
        children: [
          SvgPicture.asset(AssetRes.icSearchField, colorFilter: .mode(AppColors.grey2, .srcIn)),
          Expanded(
            child: TextField(
              onChanged: (v) => context.read<SearchProvider>().updateQuery(v),
              decoration: InputDecoration(hintText: StringConst.search, hintStyle: AppTextStyles.placeholder, border: .none, isDense: true),
              style: AppTextStyles.bodyRegular,
            ),
          ),
        ],
      ),
    );
  }
}
