import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:food_recipe_app_ui/core/app_colors.dart';
import 'package:food_recipe_app_ui/core/asset_res.dart';
import 'package:food_recipe_app_ui/presentation/widgets/app_bottom_nav_bar.dart';
import 'package:go_router/go_router.dart';

class MainShell extends StatelessWidget {
  final StatefulNavigationShell navigationShell;

  const MainShell({super.key, required this.navigationShell});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: navigationShell,
      floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
      floatingActionButton: FloatingActionButton(
        backgroundColor: AppColors.primary,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.all(Radius.circular(100))),
        onPressed: () {},
        child: SvgPicture.asset(AssetRes.icFabChef, colorFilter: .mode(Colors.white, .srcIn),),
      ),
      // floatingActionButton: FloatingActionButton(onPressed: (){}),
      bottomNavigationBar: AppBottomNavBar(
          currentIndex: navigationShell.currentIndex,
          onTap: (i) =>
              navigationShell.goBranch(
                  i, initialLocation: i == navigationShell.currentIndex)),
    );
  }
}
