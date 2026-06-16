import 'package:flutter/material.dart';
import '../model/meal.dart';
import '../service/api_service.dart';

class SearchProvider extends ChangeNotifier {
  final ApiService _service = ApiService();

  List<Meal> meals = [];

  bool isLoading = false;

  Future<void> searchMeal(String query) async {
    if (query.isEmpty) {
      meals.clear();
      notifyListeners();
      return;
    }

    isLoading = true;
    notifyListeners();

    try {
      meals = await _service.searchMeal(query);
    } catch (_) {
      meals = [];
    }

    isLoading = false;
    notifyListeners();
  }
}
