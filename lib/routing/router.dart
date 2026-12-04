import 'package:food_recipe_app_ui/presentation/screens/account_screen.dart';
import 'package:food_recipe_app_ui/presentation/screens/home_screen.dart';
import 'package:food_recipe_app_ui/presentation/screens/main_shell.dart';
import 'package:food_recipe_app_ui/presentation/screens/notifications_screen.dart';
import 'package:food_recipe_app_ui/presentation/screens/recipe_detail_screen.dart';
import 'package:food_recipe_app_ui/presentation/screens/search_screen.dart';
import 'package:food_recipe_app_ui/presentation/screens/welcome_screen.dart';
import 'package:go_router/go_router.dart';

GoRouter router = GoRouter(
  initialLocation: NamedRoutes.home.routeName,
  routes: [
    GoRoute(path: NamedRoutes.welcome.routeName, builder: (ctx, state) => const WelcomeScreen()),
    StatefulShellRoute.indexedStack(
      builder: (ctx, state, navigationShell) => MainShell(navigationShell: navigationShell),
      branches: [
        StatefulShellBranch(routes: [GoRoute(path: NamedRoutes.home.routeName, builder: (ctx, state) => const HomeScreen())]),
        StatefulShellBranch(routes: [GoRoute(path: NamedRoutes.search.routeName, builder: (ctx, state) => const SearchScreen())]),
        StatefulShellBranch(routes: [GoRoute(path: NamedRoutes.notifications.routeName, builder: (ctx, state) => const NotificationsScreen())]),
        StatefulShellBranch(routes: [GoRoute(path: NamedRoutes.account.routeName, builder: (ctx, state) => const AccountScreen())]),
      ],
    ),
    GoRoute(path: '${NamedRoutes.recipeDetail.routeName}/:id', builder: (ctx, state) => RecipeDetailScreen(recipeId: state.pathParameters['id'] ?? '')),
  ],
);

enum NamedRoutes {
  welcome('/welcome'),
  home('/home'),
  search('/search'),
  notifications('/notifications'),
  account('/account'),
  recipeDetail('/recipe');

  final String routeName;
  const NamedRoutes(this.routeName);
}
