import 'dart:convert';

List<Meal> mealListFromJson(String str) {
  try {
    final json = jsonDecode(str);
    if (json is Map && json.containsKey('meals')) {
      if (json["meals"] == null) return [];
      return List<Meal>.from(json["meals"].map((x) => Meal.fromJson(x)));
    }
    return [];
  } catch (e) {
    throw Exception("Error parsing meals: $e");
  }
}

class Meal {
  String? idMeal;
  String? strMeal;
  String? strMealThumb;

  Meal({this.idMeal, this.strMeal, this.strMealThumb});

  factory Meal.fromJson(Map<String, dynamic> json) => Meal(
    idMeal: json["idMeal"],
    strMeal: json["strMeal"],
    strMealThumb: json["strMealThumb"],
  );

  Map<String, dynamic> toJson() => {
    "idMeal": idMeal,
    "strMeal": strMeal,
    "strMealThumb": strMealThumb,
  };
}
