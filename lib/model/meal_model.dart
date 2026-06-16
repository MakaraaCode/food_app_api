// To parse this JSON data, do
//
//     final mealModel = mealModelFromJson(jsonString);

import 'dart:convert';

List<Category> mealModelFromJson(String str) {
  try {
    final json = jsonDecode(str);
    if (json is Map && json.containsKey('categories')) {
      return List<Category>.from(
        json["categories"].map((x) => Category.fromJson(x)),
      );
    } else if (json is List) {
      return List<Category>.from(
        json.map((x) => Category.fromJson(x)),
      );
    } else {
      throw Exception("Unexpected JSON format");
    }
  } catch (e) {
    throw Exception("Error parsing JSON: $e");
  }
}

class MealModel {
  List<Category> categories;

  MealModel({required this.categories});

  factory MealModel.fromJson(Map<String, dynamic> json) => MealModel(
    categories: List<Category>.from(
      json["categories"].map((x) => Category.fromJson(x)),
    ),
  );

  Map<String, dynamic> toJson() => {
    "categories": List<dynamic>.from(categories.map((x) => x.toJson())),
  };
}

class Category {
  String idCategory;
  String strCategory;
  String strCategoryThumb;
  String strCategoryDescription;

  Category({
    required this.idCategory,
    required this.strCategory,
    required this.strCategoryThumb,
    required this.strCategoryDescription,
  });

  factory Category.fromJson(Map<String, dynamic> json) => Category(
    idCategory: json["idCategory"] ?? "",
    strCategory: json["strCategory"] ?? "",
    strCategoryThumb: json["strCategoryThumb"] ?? "",
    strCategoryDescription: json["strCategoryDescription"] ?? "",
  );

  Map<String, dynamic> toJson() => {
    "idCategory": idCategory,
    "strCategory": strCategory,
    "strCategoryThumb": strCategoryThumb,
    "strCategoryDescription": strCategoryDescription,
  };
}
