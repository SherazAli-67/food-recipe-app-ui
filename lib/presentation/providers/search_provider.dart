import 'package:flutter/material.dart';

class SearchProvider extends ChangeNotifier {
  int selectedCategoryIndex = 0;
  String query = '';

  void selectCategory(int index) {
    selectedCategoryIndex = index;
    notifyListeners();
  }

  void updateQuery(String value) {
    query = value;
    notifyListeners();
  }
}
