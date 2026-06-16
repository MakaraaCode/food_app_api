import 'package:foodapp_api/model/meal.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:foodapp_api/provider/favorite_provider.dart';
import 'package:provider/provider.dart';
import '../provider/theme_provider.dart';
import '../provider/meal_detail_provider.dart';

class MealDetailScreen extends StatefulWidget {
  final Meal meal;

  const MealDetailScreen(this.meal, {super.key});

  @override
  State<MealDetailScreen> createState() => _MealDetailScreenState();
}

class _MealDetailScreenState extends State<MealDetailScreen> {
  @override
  void initState() {
    super.initState();

    Future.microtask(() {
      context.read<MealDetailProvider>().fetchMeal(widget.meal.idMeal ?? "");
    });
  }

  @override
  Widget build(BuildContext context) {
    final detailProvider = context.watch<MealDetailProvider>();
    bool dark = context.watch<ThemeProvider>().dark;
    final meal = widget.meal;

    return Scaffold(
      appBar: AppBar(
        title: Text(meal.strMeal ?? "Meal Detail"),
        backgroundColor: Theme.of(context).colorScheme.surface,
        titleTextStyle: TextStyle(
          fontSize: 24,
          fontWeight: FontWeight.bold,
          color: Theme.of(context).colorScheme.onSurface,
        ),
        foregroundColor: Theme.of(context).colorScheme.onSurface,
        actions: [
          Consumer<FavoriteProvider>(
            builder: (context, provider, child) {
              final isFavorite = provider.isFavorite(meal.idMeal ?? "");

              return IconButton(
                icon: Icon(
                  isFavorite ? Icons.favorite : Icons.favorite_border,
                  color: Colors.red,
                ),
                onPressed: () {
                  provider.toggleFavorite(meal);
                },
              );
            },
          ),
        ],
      ),
      body: detailProvider.isLoading
          ? const Center(child: CircularProgressIndicator())
          : ListView(
              padding: EdgeInsets.all(16),
              children: [
                // Image
                ClipRRect(
                  borderRadius: BorderRadius.circular(12),
                  child: CachedNetworkImage(
                    imageUrl:
                        detailProvider.meal?.strMealThumb ??
                        meal.strMealThumb ??
                        "",
                    placeholder: (_, _) =>
                        Container(height: 250, color: Colors.grey),
                    errorWidget: (_, _, _) => Container(
                      height: 250,
                      color: Colors.grey.shade800,
                      child: Icon(Icons.error, color: Colors.white),
                    ),
                    width: double.maxFinite,
                    height: 250,
                    fit: BoxFit.cover,
                  ),
                ),
                SizedBox(height: 16),

                // Meal Name
                Text(
                  meal.strMeal ?? "Unknown Meal",
                  style: const TextStyle(
                    fontSize: 28,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                const SizedBox(height: 8),

                Text(
                  "Meal ID: ${meal.idMeal}",
                  style: TextStyle(color: Colors.grey, fontSize: 16),
                ),

                const SizedBox(height: 20),

                Card(
                  child: ListTile(
                    leading: const Icon(Icons.category),
                    title: const Text("Category"),
                    subtitle: Text(
                      detailProvider.meal?.strCategory ?? "Unknown",
                    ),
                  ),
                ),
                const SizedBox(height: 10),

                Card(
                  child: ListTile(
                    leading: const Icon(Icons.public),
                    title: const Text("Area"),
                    subtitle: Text(detailProvider.meal?.strArea ?? "Unknown"),
                  ),
                ),
                const SizedBox(height: 10),

                Card(
                  child: Padding(
                    padding: const EdgeInsets.all(16),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          "Instructions",
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                          ),
                        ),

                        const SizedBox(height: 10),

                        Text(
                          detailProvider.meal?.strInstructions ??
                              "No instructions available",
                        ),
                      ],
                    ),
                  ),
                ),

                // Action Button
                FilledButton.icon(
                  onPressed: () {
                    final provider = context.read<FavoriteProvider>();

                    provider.toggleFavorite(meal);

                    final isFavorite = provider.isFavorite(meal.idMeal ?? "");

                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Text(
                          isFavorite
                              ? "${meal.strMeal} added to favorites"
                              : "${meal.strMeal} removed from favorites",
                        ),
                      ),
                    );
                  },
                  icon: Consumer<FavoriteProvider>(
                    builder: (context, provider, child) {
                      return Icon(
                        provider.isFavorite(meal.idMeal ?? "")
                            ? Icons.favorite
                            : Icons.favorite_border,
                      );
                    },
                  ),
                  style: ButtonStyle(
                    backgroundColor: WidgetStatePropertyAll(
                      dark ? Colors.orange.shade700 : Colors.orange,
                    ),
                    foregroundColor: WidgetStatePropertyAll(Colors.white),
                  ),
                  label: Text("Add to Favorites"),
                ),
              ],
            ),
    );
  }
}
