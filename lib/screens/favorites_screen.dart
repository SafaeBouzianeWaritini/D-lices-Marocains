import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../providers/favorite_provider.dart';
import 'recipe_list_screen.dart'; // Réutilise le RecipeCard

class FavoritesScreen extends StatelessWidget {
  const FavoritesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // Écoute uniquement la liste des recettes favorites
    final provider = Provider.of<FavoriteProvider>(context);

    // Récupère la liste des recettes déjà filtrées et mises à jour par le provider
    final favoriteRecipes = provider.favoriteRecipes;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Mes Recettes Favorites'),
      ),

      // Vérifier si la liste des favoris est vide
      body: favoriteRecipes.isEmpty
          ? Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.star_border, size: 80, color: Colors.grey[400]),
                  const SizedBox(height: 10),
                  const Text(
                    'Vous n\'avez pas encore de favoris.',
                    style: TextStyle(fontSize: 18, color: Colors.grey),
                  ),
                  const Text(
                    'Ajoutez une recette pour la voir ici.',
                    style: TextStyle(fontSize: 16, color: Colors.grey),
                  ),
                ],
              ),
            )
          : ListView.builder(
              padding: const EdgeInsets.all(10.0),
              // Définit le nombre d'éléments à afficher dans la liste
              itemCount: favoriteRecipes.length, 
              itemBuilder: (context, index) {
                // Récupère l'objet Recipe pour l'index courant
                final recipe = favoriteRecipes[index];
                // Réutilise le même widget Card pour l'affichage
                return RecipeCard(recipe: recipe);
              },
            ),
    );
  }
}