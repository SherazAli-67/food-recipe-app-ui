import 'package:flutter/material.dart';
import 'package:food_recipe_app_ui/presentation/widgets/app_bottom_nav_bar.dart';
import 'package:go_router/go_router.dart';

class MainShell extends StatelessWidget {
  final StatefulNavigationShell navigationShell;

  const MainShell({super.key, required this.navigationShell});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: navigationShell,
      // floatingActionButton: FloatingActionButton(onPressed: (){}),
      bottomNavigationBar: AppBottomNavBar(
          currentIndex: navigationShell.currentIndex,
          onTap: (i) =>
              navigationShell.goBranch(
                  i, initialLocation: i == navigationShell.currentIndex)),
    );
  }
}
