import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:food_recipe_app_ui/constants/number_constant.dart';
import 'package:food_recipe_app_ui/core/app_colors.dart';
import 'package:food_recipe_app_ui/core/asset_res.dart';

class AppBottomNavBar extends StatelessWidget {
  final int currentIndex;
  final ValueChanged<int> onTap;

  const AppBottomNavBar({super.key, required this.currentIndex, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return  BottomAppBar(
        color: Colors.white,
        notchMargin: 8.0,
        shape: AutomaticNotchedShape(
          RoundedRectangleBorder(borderRadius: .circular(20), ),
          StadiumBorder(side: BorderSide(),),
        ),
      child: DecoratedBox(
        decoration: BoxDecoration(color: Colors.transparent,
            boxShadow: [
              BoxShadow(color: AppColors.navShadow,
                  blurRadius: 40,
                  offset: Offset(0, -10))
            ]),
        child: Row(
          mainAxisAlignment: .spaceAround,
          children: [
            _buildNavItem(index: 0, icon: AssetRes.icHome, activeIcon: AssetRes.icHome),
            _buildNavItem(index: 1, icon: AssetRes.icSearch, activeIcon: AssetRes.icSearchActive),
            const SizedBox(width: NumberConstant.fabSize),
            _buildNavItem(index: 2, icon: AssetRes.icNotification, activeIcon: AssetRes.icNotification),
            _buildNavItem(index: 3, icon: AssetRes.icProfile, activeIcon: AssetRes.icProfileActive),
          ],
        ),
      ),
    );
  }

  Widget _buildNavItem({required int index, required String icon, required String activeIcon}) {
    final active = currentIndex == index;
    return GestureDetector(
      onTap: () => onTap(index),
      behavior: .opaque,
      child: Padding(
        padding: .symmetric(horizontal: 16, vertical: 12),
        child: SvgPicture.asset(active ? activeIcon : icon, colorFilter: .mode(active ? AppColors.secondary : AppColors.grey2, .srcIn)),
      ),
    );
  }
}
