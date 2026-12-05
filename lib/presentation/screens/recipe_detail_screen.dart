import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:food_recipe_app_ui/constants/number_constant.dart';
import 'package:food_recipe_app_ui/constants/string_const.dart';
import 'package:food_recipe_app_ui/core/app_colors.dart';
import 'package:food_recipe_app_ui/core/app_data.dart';
import 'package:food_recipe_app_ui/core/app_textstyles.dart';
import 'package:food_recipe_app_ui/core/asset_res.dart';
import 'package:food_recipe_app_ui/core/models/ingredient_model.dart';
import 'package:food_recipe_app_ui/presentation/providers/recipe_detail_provider.dart';
import 'package:food_recipe_app_ui/presentation/widgets/compact_recipe_card.dart';
import 'package:food_recipe_app_ui/presentation/widgets/primary_button.dart';
import 'package:food_recipe_app_ui/presentation/widgets/section_header.dart';
import 'package:food_recipe_app_ui/routing/router.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';

class RecipeDetailScreen extends StatelessWidget {
  final String recipeId;

  const RecipeDetailScreen({super.key, required this.recipeId});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(create: (_) => RecipeDetailProvider(recipeId), child: const _RecipeDetailView());
  }
}

class _RecipeDetailView extends StatelessWidget {
  const _RecipeDetailView();

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<RecipeDetailProvider>();
    final recipe = provider.recipe;
    final heroHeight = MediaQuery.sizeOf(context).height * NumberConstant.detailHeroRatio;
    return Scaffold(
      backgroundColor: AppColors.white,
      body: CustomScrollView(
        slivers: [
          SliverToBoxAdapter(
            child: Stack(
              children: [
                Image.asset(recipe.image, height: heroHeight, width: double.infinity, fit: .cover),
                SafeArea(
                  child: Padding(
                    padding: .symmetric(horizontal: NumberConstant.horizontalPadding, vertical: 8),
                    child: Row(
                      mainAxisAlignment: .spaceBetween,
                      children: [
                        _buildIconButton(AssetRes.icClose, () => context.pop()),
                        _buildIconButton(provider.isFavorite ? AssetRes.icHeartFilled : AssetRes.icHeart, () => context.read<RecipeDetailProvider>().toggleFavorite(), color: AppColors.secondary),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
          SliverToBoxAdapter(
            child: Transform.translate(
              offset: const Offset(0, -24),
              child: Container(
                decoration: BoxDecoration(color: AppColors.white, borderRadius: .vertical(top: .circular(32))),
                padding: .fromLTRB(NumberConstant.horizontalPadding, 24, NumberConstant.horizontalPadding, 32),
                child: Column(
                  crossAxisAlignment: .start,
                  spacing: NumberConstant.itemSpacing,
                  children: [
                    Center(child: Container(width: 50, height: 5, decoration: BoxDecoration(color: AppColors.grey4, borderRadius: .circular(100)))),
                    Row(
                      crossAxisAlignment: .start,
                      children: [
                        Expanded(child: Text(recipe.title, style: AppTextStyles.heading3)),
                        Row(
                          spacing: 4,
                          children: [
                            SvgPicture.asset(AssetRes.icTimeDetail, colorFilter: .mode(AppColors.grey2, .srcIn)),
                            Text('${recipe.minutes} ${StringConst.minSuffix}', style: AppTextStyles.meta),
                          ],
                        ),
                      ],
                    ),
                    GestureDetector(
                      onTap: () => context.read<RecipeDetailProvider>().toggleDescription(),
                      child: RichText(
                        text: TextSpan(
                          style: AppTextStyles.meta,
                          children: [
                            TextSpan(text: provider.showFullDescription ? '${recipe.description}. Perfect for a light and healthy meal any night of the week. ' : '${recipe.description} '),
                            TextSpan(text: StringConst.viewMore, style: AppTextStyles.bodyMedium.copyWith(color: AppColors.primary)),
                          ],
                        ),
                      ),
                    ),
                    if (recipe.nutrition != null) _buildNutritionGrid(recipe.nutrition!.carbs, recipe.nutrition!.proteins, recipe.nutrition!.fats, recipe.nutrition!.calories),
                    _buildTabs(provider, context),
                    if (provider.isIngredientsTab) ..._buildIngredients(provider, context) else ..._buildInstructions(recipe.instructions),
                    PrimaryButton(label: StringConst.addToCart, backgroundColor: AppColors.secondary, onTap: () {}),
                    Text(StringConst.creator, style: AppTextStyles.sectionTitle),
                    Row(
                      spacing: 12,
                      children: [
                        CircleAvatar(radius: 24, backgroundImage: AssetImage(recipe.creator.image)),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: .start,
                            spacing: 4,
                            children: [
                              Text(recipe.creator.name, style: AppTextStyles.bodyMedium),
                              Text(recipe.creator.bio.isEmpty ? StringConst.recipeDeveloper : recipe.creator.bio, style: AppTextStyles.smallRegular.copyWith(color: AppColors.grey1)),
                            ],
                          ),
                        ),
                      ],
                    ),
                    SectionHeader(title: StringConst.relatedRecipes),
                    SizedBox(
                      height: NumberConstant.compactCardHeight,
                      child: ListView.separated(
                        scrollDirection: .horizontal,
                        itemCount: AppData.compactRecipes.length,
                        separatorBuilder: (_, _) => const SizedBox(width: NumberConstant.cardGap),
                        itemBuilder: (ctx, i) {
                          final related = AppData.compactRecipes[i];
                          return CompactRecipeCard(recipe: related, onTap: () => context.push('${NamedRoutes.recipeDetail.routeName}/${related.id}'));
                        },
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildIconButton(String icon, VoidCallback onTap, {Color color = AppColors.dark}) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        decoration: BoxDecoration(color: AppColors.white, borderRadius: .circular(10), boxShadow: [BoxShadow(color: AppColors.cardShadow, blurRadius: 16, offset: Offset(0, 2))]),
        padding: .all(8),
        child: SvgPicture.asset(icon, colorFilter: .mode(color, .srcIn)),
      ),
    );
  }

  Widget _buildNutritionGrid(String carbs, String proteins, String fats, String calories) {
    return Column(
      spacing: 12,
      children: [
        Row(spacing: 12, children: [_buildNutritionItem(AssetRes.icProteins, '$carbs ${StringConst.carbsSuffix}'), _buildNutritionItem(AssetRes.icProteins, '$proteins ${StringConst.proteinsSuffix}')]),
        Row(spacing: 12, children: [_buildNutritionItem(AssetRes.icFats, '$calories ${StringConst.kcalSuffix}'), _buildNutritionItem(AssetRes.icFats, '$fats ${StringConst.fatsSuffix}')]),
      ],
    );
  }

  Widget _buildNutritionItem(String icon, String label) {
    return Expanded(
      child: Container(
        decoration: BoxDecoration(color: AppColors.nutritionBg, borderRadius: .circular(12)),
        padding: .symmetric(horizontal: 12, vertical: 8),
        child: Row(
          spacing: 8,
          children: [
            Container(decoration: BoxDecoration(color: AppColors.white, borderRadius: .circular(8)), padding: .all(8), child: SvgPicture.asset(icon)),
            Expanded(child: Text(label, style: AppTextStyles.bodyRegular, overflow: .ellipsis)),
          ],
        ),
      ),
    );
  }

  Widget _buildTabs(RecipeDetailProvider provider, BuildContext context) {
    return Container(
      decoration: BoxDecoration(color: AppColors.chipBg, borderRadius: .circular(NumberConstant.cardRadius)),
      padding: .all(4),
      child: Row(
        children: [
          Expanded(
            child: GestureDetector(
              onTap: () => context.read<RecipeDetailProvider>().toggleTab(true),
              child: Container(
                decoration: BoxDecoration(color: provider.isIngredientsTab ? AppColors.primary : Colors.transparent, borderRadius: .circular(12)),
                padding: .symmetric(vertical: 12),
                alignment: .center,
                child: Text(StringConst.ingredients, style: AppTextStyles.bodyBold.copyWith(color: provider.isIngredientsTab ? AppColors.white : AppColors.dark)),
              ),
            ),
          ),
          Expanded(
            child: GestureDetector(
              onTap: () => context.read<RecipeDetailProvider>().toggleTab(false),
              child: Container(
                decoration: BoxDecoration(color: !provider.isIngredientsTab ? AppColors.primary : Colors.transparent, borderRadius: .circular(12)),
                padding: .symmetric(vertical: 12),
                alignment: .center,
                child: Text(StringConst.instructions, style: AppTextStyles.bodyBold.copyWith(color: !provider.isIngredientsTab ? AppColors.white : AppColors.dark)),
              ),
            ),
          ),
        ],
      ),
    );
  }

  List<Widget> _buildIngredients(RecipeDetailProvider provider, BuildContext context) {
    return [
      Column(
        spacing: 12,
        children: [
          Row(
            crossAxisAlignment: .start,
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: .start,
                  spacing: 4,
                  children: [
                    Text(StringConst.ingredients, style: AppTextStyles.sectionTitle),
                    Text('${provider.ingredients.length} ${StringConst.itemSuffix}', style: AppTextStyles.bodyRegular.copyWith(color: AppColors.greySoft)),
                  ],
                ),
              ),
              Text(StringConst.addAllToCart, style: AppTextStyles.seeAll),
            ],
          ),
          ...List.generate(provider.ingredients.length, (i) => _buildIngredientItem(provider.ingredients[i], i, context)),
        ],
      ),
    ];
  }

  Widget _buildIngredientItem(IngredientModel item, int index, BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: .circular(NumberConstant.cardRadius),
        boxShadow: [BoxShadow(color: AppColors.cardShadow, blurRadius: 8, offset: Offset(0, 2))],
      ),
      padding: .all(16),
      child: Row(
        children: [
          Container(
            width: 48,
            height: 48,
            decoration: BoxDecoration(color: AppColors.grey4, borderRadius: .circular(8)),
            alignment: .center,
            child: Image.asset(item.image, width: 32, height: 32, fit: .contain),
          ),
          Expanded(child: Padding(padding: .symmetric(horizontal: 16), child: Text(item.name, style: AppTextStyles.bodyLargeBold))),
          Row(
            spacing: 6,
            children: [
              GestureDetector(onTap: () => context.read<RecipeDetailProvider>().decrement(index), child: SvgPicture.asset(AssetRes.icMinus)),
              Text('${item.quantity}', style: AppTextStyles.bodyMedium),
              GestureDetector(onTap: () => context.read<RecipeDetailProvider>().increment(index), child: SvgPicture.asset(AssetRes.icPlus)),
            ],
          ),
        ],
      ),
    );
  }

  List<Widget> _buildInstructions(List<String> instructions) {
    return List.generate(
      instructions.length,
      (i) => Row(
        crossAxisAlignment: .start,
        spacing: 12,
        children: [
          Text('${i + 1}.', style: AppTextStyles.bodyBold),
          Expanded(child: Text(instructions[i], style: AppTextStyles.bodyRegular)),
        ],
      ),
    );
  }
}
