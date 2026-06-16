import 'package:flutter/material.dart';
import 'package:foodapp_api/provider/search_provider.dart';
import 'package:foodapp_api/screens/meal_detail_screen.dart';
import 'package:provider/provider.dart';
import 'package:google_fonts/google_fonts.dart';

class SearchScreen extends StatefulWidget {
  const SearchScreen({super.key});

  @override
  State<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends State<SearchScreen> {
  final TextEditingController searchController = TextEditingController();

  final List<String> popularSearches = [
    "Chicken",
    "Beef",
    "Seafood",
    "Dessert",
    "Pasta",
    "Pizza",
  ];

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<SearchProvider>();

    return Scaffold(
      appBar: AppBar(
        title: const Text("Search Meals"),
        backgroundColor: Theme.of(context).colorScheme.surface,
        titleTextStyle: GoogleFonts.poppins(
          fontSize: 22,
          fontWeight: FontWeight.bold,
          color: Theme.of(context).colorScheme.onSurface,
        ),
      ),
      body: Column(
        children: [
          Container(
            margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(15),
              boxShadow: [BoxShadow(color: Colors.black12)],
            ),
            child: TextField(
              controller: searchController,
              decoration: InputDecoration(
                hintText: "Search meals...",
                prefixIcon: Icon(Icons.search),
                border: InputBorder.none,
                // filled: true,
                // fillColor: Colors.grey,
              ),
              onChanged: (value) {
                context.read<SearchProvider>().searchMeal(value);
              },
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Align(
              alignment: Alignment.centerLeft,
              child: Text(
                "Popular Searches",
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
            ),
          ),
          const SizedBox(height: 10),
          Padding(
            padding: const EdgeInsets.all(8),
            child: Wrap(
              spacing: 8,
              runSpacing: 8,
              children: popularSearches.map((item) {
                return ActionChip(
                  label: Text(item),
                  onPressed: () {
                    searchController.text = item;

                    context.read<SearchProvider>().searchMeal(item);
                  },
                );
              }).toList(),
            ),
          ),

          const SizedBox(height: 20),
          Expanded(
            child: provider.isLoading
                ? const Center(child: CircularProgressIndicator())
                : provider.meals.isEmpty
                ? Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: const [
                      Icon(
                        Icons.restaurant_menu,
                        size: 100,
                        color: Colors.grey,
                      ),
                      SizedBox(height: 10),
                      Text(
                        "Search your favorite meals",
                        style: TextStyle(fontSize: 18),
                      ),
                    ],
                  )
                : ListView.builder(
                    itemCount: provider.meals.length,
                    itemBuilder: (context, index) {
                      final meal = provider.meals[index];

                      return Card(
                        margin: const EdgeInsets.symmetric(
                          horizontal: 16,
                          vertical: 6,
                        ),
                        child: ListTile(
                          leading: ClipRRect(
                            borderRadius: BorderRadius.circular(8),
                            child: Image.network(
                              meal.strMealThumb ?? "",
                              width: 60,
                              height: 60,
                              fit: BoxFit.cover,
                            ),
                          ),
                          title: Text(meal.strMeal ?? ""),
                          subtitle: Text("ID: ${meal.idMeal}"),
                          trailing: const Icon(Icons.arrow_forward_ios),
                          onTap: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (_) => MealDetailScreen(meal),
                              ),
                            );
                          },
                        ),
                      );
                    },
                  ),
          ),
        ],
      ),
    );
  }
}
