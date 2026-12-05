import 'package:flutter/material.dart';
import 'package:food_recipe_app_ui/constants/number_constant.dart';
import 'package:food_recipe_app_ui/presentation/screens/account_screen.dart';
import 'package:food_recipe_app_ui/presentation/screens/home_screen.dart';
import 'package:food_recipe_app_ui/presentation/screens/main_shell.dart';
import 'package:food_recipe_app_ui/presentation/screens/notifications_screen.dart';
import 'package:food_recipe_app_ui/presentation/screens/recipe_detail_screen.dart';
import 'package:food_recipe_app_ui/presentation/screens/search_screen.dart';
import 'package:food_recipe_app_ui/presentation/screens/welcome_screen.dart';
import 'package:go_router/go_router.dart';

CustomTransitionPage<void> _fadeSlidePage({
  required LocalKey key,
  required Widget child,
  Duration duration = NumberConstant.motionNormal,
}) {
  return CustomTransitionPage<void>(
    key: key,
    child: child,
    transitionDuration: duration,
    reverseTransitionDuration: duration,
    transitionsBuilder: (context, animation, secondaryAnimation, child) {
      if (MediaQuery.disableAnimationsOf(context)) return child;
      final curved = CurvedAnimation(parent: animation, curve: Curves.easeOutCubic);
      return FadeTransition(
        opacity: curved,
        child: SlideTransition(
          position: Tween<Offset>(begin: const Offset(0, 0.04), end: Offset.zero).animate(curved),
          child: child,
        ),
      );
    },
  );
}

GoRouter router = GoRouter(
  initialLocation: NamedRoutes.welcome.routeName,
  routes: [
    GoRoute(
      path: NamedRoutes.welcome.routeName,
      pageBuilder: (ctx, state) => _fadeSlidePage(key: state.pageKey, child: const WelcomeScreen()),
    ),
    StatefulShellRoute.indexedStack(
      pageBuilder: (ctx, state, navigationShell) => _fadeSlidePage(
        key: state.pageKey,
        child: MainShell(navigationShell: navigationShell),
      ),
      branches: [
        StatefulShellBranch(routes: [GoRoute(path: NamedRoutes.home.routeName, builder: (ctx, state) => const HomeScreen())]),
        StatefulShellBranch(routes: [GoRoute(path: NamedRoutes.search.routeName, builder: (ctx, state) => const SearchScreen())]),
        StatefulShellBranch(routes: [GoRoute(path: NamedRoutes.notifications.routeName, builder: (ctx, state) => const NotificationsScreen())]),
        StatefulShellBranch(routes: [GoRoute(path: NamedRoutes.account.routeName, builder: (ctx, state) => const AccountScreen())]),
      ],
    ),
    GoRoute(
      path: '${NamedRoutes.recipeDetail.routeName}/:id',
      builder: (ctx, state) => RecipeDetailScreen(recipeId: state.pathParameters['id'] ?? ''),
    ),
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
