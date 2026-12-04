import 'package:food_recipe_app_ui/core/models/creator_model.dart';
import 'package:food_recipe_app_ui/core/models/ingredient_model.dart';
import 'package:food_recipe_app_ui/core/models/nutrition_model.dart';

class RecipeModel {
  final String id;
  final String title;
  final String image;
  final String? categoryId;
  final int minutes;
  final int kcal;
  final CreatorModel creator;
  final String description;
  final NutritionModel? nutrition;
  final List<IngredientModel> ingredients;
  final List<String> instructions;
  final bool isFavorite;

  const RecipeModel({
    required this.id,
    required this.title,
    required this.image,
    this.categoryId,
    required this.minutes,
    required this.kcal,
    required this.creator,
    this.description = '',
    this.nutrition,
    this.ingredients = const [],
    this.instructions = const [],
    this.isFavorite = false,
  });
}
