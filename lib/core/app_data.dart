import 'package:food_recipe_app_ui/core/asset_res.dart';
import 'package:food_recipe_app_ui/core/models/category_model.dart';
import 'package:food_recipe_app_ui/core/models/creator_model.dart';
import 'package:food_recipe_app_ui/core/models/ingredient_model.dart';
import 'package:food_recipe_app_ui/core/models/nutrition_model.dart';
import 'package:food_recipe_app_ui/core/models/recipe_model.dart';
import 'package:food_recipe_app_ui/core/models/user_profile_model.dart';

class AppData {
  static const userProfile = UserProfileModel(id: 'u1', name: 'Alena Sabyan', role: 'Recipe Developer', image: AssetRes.avatarAlena);

  static const creators = [
    CreatorModel(id: 'c1', name: 'James Spader', image: AssetRes.avatarJames),
    CreatorModel(id: 'c2', name: 'Alice Fala', image: AssetRes.avatarAlice),
    CreatorModel(id: 'c3', name: 'Agnes', image: AssetRes.avatarAgnes),
    CreatorModel(id: 'c4', name: 'Natalia Luca', image: AssetRes.avatarNatalia, bio: "I'm the author and recipe developer."),
    CreatorModel(id: 'c5', name: 'Navabi Balqis', image: AssetRes.avatarNavabi),
  ];

  static const categories = [
    CategoryModel(id: 'cat1', name: 'Breakfast'),
    CategoryModel(id: 'cat2', name: 'Lunch'),
    CategoryModel(id: 'cat3', name: 'Dinner'),
    CategoryModel(id: 'cat4', name: 'Snack'),
  ];

  static final featuredRecipes = [
    RecipeModel(id: 'r1', title: 'Asian white noodle with extra seafood', image: AssetRes.featuredNoodles, minutes: 20, kcal: 250, creator: creators[0], categoryId: 'cat2'),
    RecipeModel(id: 'r2', title: 'Healthy Taco Salad for dinner', image: AssetRes.recipeTacoSalad, minutes: 15, kcal: 120, creator: creators[3], categoryId: 'cat3'),
  ];

  static final popularRecipes = [
    RecipeModel(id: 'r2', title: 'Healthy Taco Salad with fresh vegetable', image: AssetRes.popularRecipeTaco, minutes: 20, kcal: 120, creator: creators[3], categoryId: 'cat2', isFavorite: true),
    RecipeModel(id: 'r3', title: 'Japanese-style Pancakes Recipe', image: AssetRes.recipePancakes, minutes: 20, kcal: 64, creator: creators[1], categoryId: 'cat1'),
  ];

  static final compactRecipes = [
    RecipeModel(id: 'r4', title: 'Egg & Avo...', image: AssetRes.recipeEggAvo, minutes: 10, kcal: 90, creator: creators[1], categoryId: 'cat1'),
    RecipeModel(id: 'r5', title: 'Bowl of r...', image: AssetRes.recipeBowl, minutes: 15, kcal: 180, creator: creators[0], categoryId: 'cat2'),
    RecipeModel(id: 'r6', title: 'Chicken S...', image: AssetRes.recipeChicken, minutes: 25, kcal: 220, creator: creators[2], categoryId: 'cat3'),
  ];

  static final editorChoiceRecipes = [
    RecipeModel(id: 'r7', title: 'Easy homemade beef burger', image: AssetRes.recipeBeefBurger, minutes: 25, kcal: 320, creator: creators[0], categoryId: 'cat2'),
    RecipeModel(id: 'r8', title: 'Blueberry with egg for breakfast', image: AssetRes.recipeBlueberry, minutes: 15, kcal: 150, creator: creators[1], categoryId: 'cat1'),
    RecipeModel(id: 'r9', title: 'Toast with egg for breakfast', image: AssetRes.recipeSandwich, minutes: 10, kcal: 180, creator: creators[2], categoryId: 'cat1'),
  ];

  static final favoriteRecipes = [
    RecipeModel(id: 'r10', title: 'Sunny Egg & Toast Avocado', image: AssetRes.recipeEggAvo, minutes: 15, kcal: 160, creator: creators[1], isFavorite: true),
    RecipeModel(id: 'r11', title: 'Bowl of noodle with beef', image: AssetRes.recipeBowl, minutes: 20, kcal: 280, creator: creators[0], isFavorite: true),
    RecipeModel(id: 'r12', title: 'Easy homemade beef burger', image: AssetRes.recipeBurger, minutes: 25, kcal: 320, creator: creators[2], isFavorite: true),
    RecipeModel(id: 'r13', title: 'Half boiled egg sandwich', image: AssetRes.recipeSandwich, minutes: 12, kcal: 200, creator: creators[3], isFavorite: true),
    RecipeModel(id: 'r14', title: 'Sunny side up with avocado', image: AssetRes.recipeSunnySide, minutes: 10, kcal: 140, creator: creators[4], isFavorite: true),
    RecipeModel(id: 'r15', title: 'Sandwich with strawberry jam', image: AssetRes.recipeStrawberry, minutes: 8, kcal: 170, creator: creators[1], isFavorite: true),
  ];

  static final defaultIngredients = [
    IngredientModel(id: 'i1', name: 'Tortilla Chips', image: AssetRes.ingTortilla, quantity: 2),
    IngredientModel(id: 'i2', name: 'Avocado', image: AssetRes.ingAvocado, quantity: 1),
    IngredientModel(id: 'i3', name: 'Red Cabbage', image: AssetRes.ingCabbage, quantity: 9),
    IngredientModel(id: 'i4', name: 'Peanuts', image: AssetRes.ingPeanuts, quantity: 1),
    IngredientModel(id: 'i5', name: 'Red Onions', image: AssetRes.ingOnions, quantity: 1),
  ];

  static final tacoSaladDetail = RecipeModel(
    id: 'r2',
    title: 'Healthy Taco Salad',
    image: AssetRes.recipeDetailHero,
    minutes: 15,
    kcal: 120,
    creator: creators[3],
    categoryId: 'cat2',
    description: 'This Healthy Taco Salad is the universal delight of taco night',
    nutrition: NutritionModel(carbs: '65g', proteins: '27g', fats: '91g', calories: '120'),
    ingredients: defaultIngredients,
    instructions: [
      'Wash and chop all vegetables into bite-sized pieces.',
      'Toss cabbage, onions, and avocado in a large bowl.',
      'Add tortilla chips and peanuts on top.',
      'Serve immediately with your favorite dressing.',
    ],
  );

  static List<RecipeModel> get allRecipes => [
        ...featuredRecipes,
        ...popularRecipes,
        ...compactRecipes,
        ...editorChoiceRecipes,
        ...favoriteRecipes,
        tacoSaladDetail,
      ];

  static RecipeModel? recipeById(String id) {
    try {
      return allRecipes.firstWhere((r) => r.id == id);
    } catch (_) {
      return tacoSaladDetail;
    }
  }
}
