import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../providers/favorite_provider.dart';
import '../models/recipe.dart';
import 'recipe_detail_screen.dart';

class RecipeListScreen extends StatefulWidget {
  const RecipeListScreen({super.key});

  @override
  State<RecipeListScreen> createState() => _RecipeListScreenState();
}

class _RecipeListScreenState extends State<RecipeListScreen> {
  // Controleur pour gérer le texte entré dans la barre de recherche 
  final TextEditingController _searchController = TextEditingController();

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    // Écoute les changements dans le Provider (pour la recherche)
    // Pour que l'écran soit rafraichi quand une recherche est effectuée
    final provider = Provider.of<FavoriteProvider>(context);

    // Récupère la liste des recettes
    final recipesToShow = provider.searchableRecipes;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Recettes Culinaires'),
        actions: [
          // Bouton pour la liste des favoris
          IconButton(
            icon: const Icon(Icons.favorite),
            onPressed: () {
              Navigator.of(context).pushNamed('/favorites');
            },
          ),
        ],
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(60.0),
          child: Padding(
            padding: const EdgeInsets.all(8.0),
            child: TextField(
              controller: _searchController,
              onChanged: (query) {
                // Déclenche la recherche dans le provider
                provider.searchRecipes(query);
              },
              decoration: InputDecoration(
                hintText: 'Rechercher une recette...',
                prefixIcon: const Icon(Icons.search, color: Colors.white70),
                suffixIcon: IconButton(
                  icon: const Icon(Icons.clear, color: Colors.white70),
                  onPressed: () {
                    _searchController.clear();
                    provider.searchRecipes(''); // Réinitialise la liste
                    FocusScope.of(context).unfocus();
                  },
                ),
                filled: true,
                fillColor: Colors.white.withOpacity(0.2),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(15.0),
                  borderSide: BorderSide.none,
                ),
                hintStyle: const TextStyle(color: Colors.white70),
              ),
              style: const TextStyle(color: Colors.white),
            ),
          ),
        ),
      ),
      body: recipesToShow.isEmpty
          ? const Center(child: Text('Aucune recette trouvée.'))
          : ListView.builder(
              padding: const EdgeInsets.all(10.0),
              itemCount: recipesToShow.length,
              itemBuilder: (context, index) {
                final recipe = recipesToShow[index];
                return RecipeCard(recipe: recipe);
              },
            ),
    );
  }
}

// Widget pour afficher la Card de recette
class RecipeCard extends StatelessWidget {
  final Recipe recipe;

  const RecipeCard({required this.recipe, super.key});

  @override
  Widget build(BuildContext context) {
    // Écoute seulement pour le statut de favori
    // Lit l'état du favori sans écouter les changements globaux
    final isFav = Provider.of<FavoriteProvider>(context).isFavorite(recipe.id);

    return Card(
      margin: const EdgeInsets.symmetric(vertical: 8.0),
      // InkWell rend la carte cliquable avec un effet d'ondulation visuel 
      child: InkWell(
        onTap: () {
          // Navigation vers l'écran de détails
          Navigator.of(context).push(MaterialPageRoute(
            builder: (ctx) => RecipeDetailScreen(recipe: recipe),
          ));
        },
        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Row(
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(10.0),
                child: Image.asset(
                  'assets/images/${recipe.imageUrl}',
                  width: 100,
                  height: 100,
                  fit: BoxFit.cover,
                  errorBuilder: (context, error, stackTrace) => 
                    const Icon(Icons.image_not_supported, size: 50),
                ),
              ),
              const SizedBox(width: 15),
              // Permet au nom de la recette de prendre tout l'espace restant dans la ligne
              Expanded(
                child: Text(
                  recipe.name,
                  style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFFC76200),
                  ),
                ),
              ),
              // Icône Favori (plein ou vide) affichée ici
              Icon(
                isFav ? Icons.favorite : Icons.favorite_border,
                color: isFav ? Colors.red : Colors.grey,
              ),
            ],
          ),
        ),
      ),
    );
  }
}