import 'package:flutter/material.dart';
import 'package:foodapp_api/provider/favorite_provider.dart';
import 'package:foodapp_api/provider/meal_detail_provider.dart';
import 'package:foodapp_api/provider/search_provider.dart';
import 'package:provider/provider.dart';
import 'package:foodapp_api/provider/theme_provider.dart';

import 'package:foodapp_api/provider/state_app.dart';

Widget stateProvider() {
  return MultiProvider(
    providers: [
      ChangeNotifierProvider(create: (context) => ThemeProvider()),
      ChangeNotifierProvider(create: (context) => SearchProvider()),
      ChangeNotifierProvider(create: (context) => FavoriteProvider()),
      ChangeNotifierProvider(create: (context) => MealDetailProvider()),
    ],
    child: StateApp(),
  );
}
