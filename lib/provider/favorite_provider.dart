import 'package:flutter/material.dart';
import '../model/meal.dart';

class FavoriteProvider extends ChangeNotifier {
  final List<Meal> _favorites = [];

  List<Meal> get favorites => _favorites;

  bool isFavorite(String mealId) {
    return _favorites.any((meal) => meal.idMeal == mealId);
  }

  void toggleFavorite(Meal meal) {
    if (isFavorite(meal.idMeal ?? "")) {
      _favorites.removeWhere((m) => m.idMeal == meal.idMeal);
    } else {
      _favorites.add(meal);
    }

    notifyListeners();
  }
}
