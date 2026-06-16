import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class AboutUsScreen extends StatelessWidget {
  const AboutUsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("About Us"),
        backgroundColor: Theme.of(context).colorScheme.surface,
        titleTextStyle: GoogleFonts.poppins(
          fontSize: 22,
          fontWeight: FontWeight.bold,
          color: Theme.of(context).colorScheme.onSurface,
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            const SizedBox(height: 20),

            CircleAvatar(
              radius: 60,
              child: Icon(Icons.restaurant_menu, size: 60),
            ),

            const SizedBox(height: 16),

            Text(
              "FoodApp",
              style: GoogleFonts.poppins(
                fontSize: 28,
                fontWeight: FontWeight.bold,
              ),
            ),

            Text(
              "Discover Delicious Recipes",
              style: GoogleFonts.poppins(fontSize: 16, color: Colors.grey),
            ),

            const SizedBox(height: 30),

            Card(
              child: Padding(
                padding: EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      "About App",
                      style: GoogleFonts.poppins(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                      ),
                    ),

                    SizedBox(height: 10),

                    Text(
                      "This application allows users to browse meals, search recipes, and save favorite meals using data from TheMealDB API.",
                      style: GoogleFonts.poppins(),
                    ),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 16),

            Card(
              child: Padding(
                padding: EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      "Features",
                      style: GoogleFonts.poppins(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                      ),
                    ),

                    SizedBox(height: 10),

                    Text("✓ Browse Meals"),
                    Text("✓ Search Recipes"),
                    Text("✓ Favorite Meals"),
                    Text("✓ Dark Mode"),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 16),

            Card(
              color: Theme.of(context).colorScheme.inversePrimary,
              child: ListTile(
                leading: Icon(Icons.person_outlined),
                title: Text("Developer"),
                subtitle: Text("Nun Makara"),
              ),
            ),

            const SizedBox(height: 16),

            Text("Version 1.0.0", style: TextStyle(color: Colors.grey)),
          ],
        ),
      ),
    );
  }
}
