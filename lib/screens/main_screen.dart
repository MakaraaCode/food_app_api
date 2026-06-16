import 'package:flutter/material.dart';
import 'package:foodapp_api/screens/about_us.dart';
import 'package:foodapp_api/screens/favorite_screen.dart';
import 'package:foodapp_api/screens/search_screen.dart';
import 'package:persistent_bottom_nav_bar_v2/persistent_bottom_nav_bar_v2.dart';
import 'home_screen.dart';

class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  @override
  Widget build(BuildContext context) {
    return PersistentTabView(
      tabs: [
        PersistentTabConfig(
          screen: HomeScreen(),
          item: ItemConfig(
            icon: Icon(Icons.home_outlined),
            title: "Home",
            activeForegroundColor: Theme.of(context).colorScheme.onSurface,
          ),
        ),
        PersistentTabConfig(
          screen: SearchScreen(),
          item: ItemConfig(
            icon: Icon(Icons.search_outlined),
            title: "Search",
            activeForegroundColor: Theme.of(context).colorScheme.onSurface,
          ),
        ),
        PersistentTabConfig(
          screen: FavoriteScreen(),
          item: ItemConfig(
            icon: Icon(Icons.favorite_border),
            title: "Favorite",
            activeForegroundColor: Theme.of(context).colorScheme.onSurface,
          ),
        ),
        PersistentTabConfig(
          screen: AboutUsScreen(),
          item: ItemConfig(
            icon: Icon(Icons.person_outline),
            title: "About Us",
            activeForegroundColor: Theme.of(context).colorScheme.onSurface,
          ),
        ),
      ],
      navBarBuilder: (navBarConfig) => Style2BottomNavBar(
        navBarConfig: navBarConfig,
        navBarDecoration: NavBarDecoration(
          color: Theme.of(context).colorScheme.surface,
        ),
      ),
    );
  }
}
