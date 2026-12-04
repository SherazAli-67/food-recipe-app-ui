import 'package:flutter/material.dart';

class HomeProvider extends ChangeNotifier {
  int selectedCategoryIndex = 0;

  void selectCategory(int index) {
    selectedCategoryIndex = index;
    notifyListeners();
  }
}
