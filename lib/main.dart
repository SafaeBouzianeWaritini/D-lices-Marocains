import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'providers/favorite_provider.dart';
import 'screens/splash_screen.dart';
import 'screens/recipe_list_screen.dart';
import 'screens/favorites_screen.dart';

void main() {
  runApp(
    ChangeNotifierProvider(
      create: (context) => FavoriteProvider()..loadFavorites(), // Charge les favoris au démarrage
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Cuisine Marocaine',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        // Thème attrayant : couleurs chaudes (terre, épices)
        primarySwatch: Colors.deepOrange,
        primaryColor: const Color(0xFFC76200), // Orange/Terre
        scaffoldBackgroundColor: const Color(0xFFF5F5F5), // Fond légèrement grisé
        appBarTheme: const AppBarTheme(
          backgroundColor: Color(0xFFC76200),
          foregroundColor: Colors.white,
          elevation: 0, //Supprime l'ombre sous l'AppBar
        ),
        cardTheme: CardThemeData(
          elevation: 4,
          shape: RoundedRectangleBorder( 
            borderRadius: BorderRadius.circular(15),
          ),
        ),
      ),
      initialRoute: '/',
      routes: {
        '/': (context) => const SplashScreen(),
        '/home': (context) => const RecipeListScreen(),
        '/favorites': (context) => const FavoritesScreen(),
         },
      );
  }
}
