import 'package:flutter/material.dart';
import '../model/meal_detail.dart';
import '../service/api_service.dart';

class MealDetailProvider extends ChangeNotifier {
  final ApiService _service = ApiService();

  MealDetail? meal;
  bool isLoading = false;

  Future<void> fetchMeal(String id) async {
    isLoading = true;
    notifyListeners();

    meal = await _service.getMealDetail(id);

    isLoading = false;
    notifyListeners();
  }
}
