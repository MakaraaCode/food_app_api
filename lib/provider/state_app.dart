import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:foodapp_api/screens/main_screen.dart';
import 'package:foodapp_api/provider/theme_provider.dart';

class StateApp extends StatelessWidget {
  const StateApp({super.key});

  @override
  Widget build(BuildContext context) {
    Color seedColor = Colors.white;
    Color secondColor = Colors.black;

    final appBarTheme = AppBarTheme(
      backgroundColor: seedColor,
      foregroundColor: Colors.black,
    );

    final floatingTheme = FloatingActionButtonThemeData(
      backgroundColor: secondColor,
      foregroundColor: Colors.white,
    );

    bool dark = context.watch<ThemeProvider>().dark;

    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: MainScreen(),
      themeMode: dark ? ThemeMode.dark : ThemeMode.light,
      theme: ThemeData(
        brightness: Brightness.light,
        colorScheme: .fromSeed(seedColor: seedColor),
        appBarTheme: appBarTheme,
        floatingActionButtonTheme: floatingTheme,
      ),
      darkTheme: ThemeData(
        brightness: Brightness.dark,
        colorScheme: .fromSeed(
          seedColor: seedColor,
          brightness: Brightness.dark,
        ),
        appBarTheme: appBarTheme,
        floatingActionButtonTheme: floatingTheme,
      ),
    );
  }
}
