import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';

import 'package:provider/provider.dart';
import '../provider/theme_provider.dart';

class DetailScreen extends StatefulWidget {
  dynamic item;

  DetailScreen(this.item, {super.key});

  @override
  State<DetailScreen> createState() => _DetailScreenState();
}

class _DetailScreenState extends State<DetailScreen> {
  @override
  Widget build(BuildContext context) {
    bool dark = context.watch<ThemeProvider>().dark;
    final item = widget.item;

    return Scaffold(
      appBar: AppBar(
        title: Text(item.strCategory ?? "Detail"),
        backgroundColor: Theme.of(context).colorScheme.surface,
        titleTextStyle: TextStyle(
          fontSize: 24,
          fontWeight: FontWeight.bold,
          color: Theme.of(context).colorScheme.onSurface,
        ),
        foregroundColor: Theme.of(context).colorScheme.onSurface,
      ),
      body: ListView(
        padding: EdgeInsets.all(16),
        children: [
          // Image
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            child: CachedNetworkImage(
              imageUrl: item.strCategoryThumb ?? "",
              placeholder: (_, _) => Container(height: 250, color: Colors.grey),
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

          // Category Name
          Padding(
            padding: EdgeInsetsGeometry.all(8),
            child: ListTile(
              // leading: Icon(Icons.category),
              title: Text("Category"),
              subtitle: Text(item.strCategory ?? "N/A"),
            ),
          ),
          SizedBox(height: 8),

          // Category ID
          Card(
            child: ListTile(
              // leading: Icon(Icons.info),
              title: Text("ID"),
              subtitle: Text(item.idCategory ?? "N/A"),
            ),
          ),
          SizedBox(height: 8),

          // Description
          Card(
            child: Padding(
              padding: EdgeInsets.all(12),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    "Description",
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                  ),
                  SizedBox(height: 8),
                  Text(
                    item.strCategoryDescription ?? "No description available",
                    style: TextStyle(fontSize: 14),
                  ),
                ],
              ),
            ),
          ),
          SizedBox(height: 16),

          // Action Button
          FilledButton.icon(
            onPressed: () {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(content: Text("${item.strCategory} selected!")),
              );
            },
            icon: Icon(Icons.check_circle),
            label: Text("Select Category"),
            style: ButtonStyle(
              padding: WidgetStatePropertyAll(
                EdgeInsets.symmetric(vertical: 12),
              ),
              backgroundColor: WidgetStatePropertyAll(
                dark ? Colors.orange.shade700 : Colors.orange,
              ),
              foregroundColor: WidgetStatePropertyAll(Colors.white),
            ),
          ),
        ],
      ),
    );
  }
}
