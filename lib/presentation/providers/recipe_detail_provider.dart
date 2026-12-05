import 'package:flutter/material.dart';
import 'package:food_recipe_app_ui/core/app_data.dart';
import 'package:food_recipe_app_ui/core/models/ingredient_model.dart';
import 'package:food_recipe_app_ui/core/models/recipe_model.dart';

class RecipeDetailProvider extends ChangeNotifier {
  late RecipeModel recipe;
  late List<IngredientModel> ingredients;
  bool isIngredientsTab = true;
  bool isFavorite = false;
  bool showFullDescription = false;

  RecipeDetailProvider(String recipeId) {
    recipe = AppData.recipeById(recipeId) ?? AppData.tacoSaladDetail;
    ingredients = List.from(AppData.defaultIngredients);
    isFavorite = recipe.isFavorite;
  }

  void toggleTab(bool ingredientsTab) {
    isIngredientsTab = ingredientsTab;
    notifyListeners();
  }

  void toggleFavorite() {
    isFavorite = !isFavorite;
    notifyListeners();
  }

  void toggleDescription() {
    showFullDescription = !showFullDescription;
    notifyListeners();
  }

  void increment(int index) {
    ingredients[index] = ingredients[index].copyWith(quantity: ingredients[index].quantity + 1);
    notifyListeners();
  }

  void decrement(int index) {
    if (ingredients[index].quantity <= 1) return;
    ingredients[index] = ingredients[index].copyWith(quantity: ingredients[index].quantity - 1);
    notifyListeners();
  }
}
