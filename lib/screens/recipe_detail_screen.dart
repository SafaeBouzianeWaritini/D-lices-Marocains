import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../models/recipe.dart';
import '../providers/favorite_provider.dart';

class RecipeDetailScreen extends StatelessWidget {
  final Recipe recipe;

  const RecipeDetailScreen({required this.recipe, super.key});

  @override
  Widget build(BuildContext context) {
    // On écoute le provider pour réagir aux changements de favori
    final provider = Provider.of<FavoriteProvider>(context);
    // Vérifie l'état actuel de la recette dans le provider
    final isFavorite = provider.isFavorite(recipe.id);

    return Scaffold(
      body: CustomScrollView(
        slivers: [
          // Type d'AppBar qui peut se contracter ou s'étendre
          SliverAppBar(
            expandedHeight: 250,
            pinned: true, // La barre (avec le titre) reste visible meme en défilant
            flexibleSpace: FlexibleSpaceBar(
              title: Text(recipe.name, style: const TextStyle(shadows: [Shadow(blurRadius: 5.0, color: Color.fromARGB(255, 245, 242, 242))])),
              background: Image.asset(
                'assets/images/${recipe.imageUrl}',
                fit: BoxFit.cover,
                errorBuilder: (context, error, stackTrace) => const Center(child: Icon(Icons.image_not_supported, size: 80)),
              ),
            ),
            actions: [
              // Bouton pour ajouter/retirer des favoris
              IconButton(
                icon: Icon(
                  isFavorite ? Icons.favorite : Icons.favorite_border,
                  color: Colors.white,
                  size: 30,
                ),
                onPressed: () {
                  // Appel du provider pour basculer l'état
                  provider.toggleFavorite(recipe);
                  
                  // Afficher un petit feedback
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text(
                        isFavorite 
                            ? '${recipe.name} retiré des favoris.' 
                            : '${recipe.name} ajouté aux favoris !',
                      ),
                      duration: const Duration(seconds: 1),
                    ),
                  );
                },
              ),
            ],
          ),
          SliverList(
            delegate: SliverChildListDelegate(
              [
                Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      _buildSectionTitle(context, 'Ingrédients 🥕'),
                      _buildContentText(recipe.ingredients),
                      
                      const Divider(height: 30),
                      
                      _buildSectionTitle(context, 'Instructions 👨‍🍳'),
                      _buildContentText(recipe.instructions),
                      
                      const SizedBox(height: 50),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // Définit la mise en forme des titres de section 
  Widget _buildSectionTitle(BuildContext context, String title) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8.0),
      child: Text(
        title,
        style: TextStyle(
          fontSize: 22,
          fontWeight: FontWeight.w800,
          color: Theme.of(context).primaryColor,
        ),
      ),
    );
  }

  Widget _buildContentText(String content) {
    return Text(
      content,
      style: const TextStyle(fontSize: 16, height: 1.5),
    );
  }
}