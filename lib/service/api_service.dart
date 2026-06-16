import 'dart:convert';

import 'package:foodapp_api/model/meal_detail.dart';
import 'package:foodapp_api/model/meal_model.dart';
import 'package:foodapp_api/model/meal.dart';
import 'package:http/http.dart' as http;
// import 'package:flutter/foundation.dart';

class ApiService {
  Future<List<MealModel>> getApi() async {
    try {
      final url = "https://www.themealdb.com/api/json/v1/1/categories.php";
      http.Response res = await http.get(Uri.parse(url));
      if (res.statusCode == 200) {
        dynamic categories = mealModelFromJson(res.body);
        // Wrap in a single MealModel for compatibility
        List<MealModel> mealData = [MealModel(categories: categories)];
        return mealData;
      } else {
        throw Exception("Error status code: ${res.statusCode}");
      }
    } catch (e) {
      throw Exception("Error: ${e.toString()}");
    }
  }

  Future<List<Meal>> getPopularMeals() async {
    try {
      final url = "https://www.themealdb.com/api/json/v1/1/search.php?s=a";
      http.Response res = await http.get(Uri.parse(url));
      if (res.statusCode == 200) {
        List<Meal> meals = mealListFromJson(res.body);
        // Return only first 10 popular meals
        return meals.take(10).toList();
      } else {
        throw Exception("Error status code: ${res.statusCode}");
      }
    } catch (e) {
      throw Exception("Error: ${e.toString()}");
    }
  }

  Future<List<Meal>> getRandomMeals() async {
    try {
      List<Meal> randomMeals = [];
      // Fetch 8 random meals
      for (int i = 0; i < 8; i++) {
        final url = "https://www.themealdb.com/api/json/v1/1/random.php";
        http.Response res = await http.get(Uri.parse(url));
        if (res.statusCode == 200) {
          List<Meal> meals = mealListFromJson(res.body);
          if (meals.isNotEmpty) {
            randomMeals.add(meals[0]);
          }
        }
      }
      return randomMeals;
    } catch (e) {
      throw Exception("Error: ${e.toString()}");
    }
  }

  Future<List<Meal>> searchMeal(String query) async {
    final response = await http.get(
      Uri.parse('https://www.themealdb.com/api/json/v1/1/search.php?s=$query'),
    );

    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);

      if (data['meals'] == null) {
        return [];
      }

      return (data['meals'] as List).map((e) => Meal.fromJson(e)).toList();
    }

    return [];
  }

  Future<MealDetail?> getMealDetail(String id) async {
    final response = await http.get(
      Uri.parse('https://www.themealdb.com/api/json/v1/1/lookup.php?i=$id'),
    );

    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);

      if (data['meals'] == null) {
        return null;
      }

      return MealDetail.fromJson(data['meals'][0]);
    }

    return null;
  }
}
