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
    return SizedBox(
      height: NumberConstant.bottomNavHeight + 32,
      child: Stack(
        alignment: .bottomCenter,
        children: [
          Positioned(
            left: 0,
            right: 0,
            bottom: 0,
            child: Container(
              height: NumberConstant.bottomNavHeight,
              decoration: BoxDecoration(color: AppColors.white, boxShadow: [BoxShadow(color: AppColors.navShadow, blurRadius: 40, offset: Offset(0, -10))]),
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
          ),
          /*Positioned(
            bottom: NumberConstant.bottomNavHeight - 28,
            child: GestureDetector(
              onTap: () {},
              child: Container(
                decoration: BoxDecoration(color: AppColors.primary, shape: .circle, boxShadow: [BoxShadow(color: AppColors.cardShadow, blurRadius: 16, offset: Offset(0, 4))]),
                padding: .all(16),
                child: SvgPicture.asset(AssetRes.icFabChef),
              ),
            ),
          ),*/
        ],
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
