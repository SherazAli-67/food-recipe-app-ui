import 'package:flutter/material.dart';
import 'package:food_recipe_app_ui/constants/string_const.dart';
import 'package:food_recipe_app_ui/core/app_colors.dart';
import 'package:food_recipe_app_ui/routing/router.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      title: StringConst.appTitle,
      debugShowCheckedModeBanner: false,
      theme: ThemeData(brightness: .light, scaffoldBackgroundColor: AppColors.white, fontFamily: 'SofiaPro'),
      routerConfig: router,
      builder: (ctx, child) => child!,
    );
  }
}


