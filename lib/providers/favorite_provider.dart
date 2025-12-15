import 'package:flutter/material.dart';
// Importe la bibliothèque pour le stockage local simple
// Utilisée pour sauvegarder les favoris entre les sessions de l'app
import 'package:shared_preferences/shared_preferences.dart';

import '../models/recipe.dart';
import '../data/recipe_data.dart'; // Pour accéder à la liste complète

class FavoriteProvider extends ChangeNotifier {
  // Liste principale qui stocke uniquement les IDs des recettes favorites
  // L'utilisation d'un Set garantit qu'il n'y a pas de doublans
  Set<int> _favoriteIds = {};
  
  // La liste des recettes filtrées pour la page des favoris
  List<Recipe> _favoriteRecipes = [];
  
  // Liste complète utilisée pour la recherche
  List<Recipe> _searchableRecipes = moroccanRecipes; 

  Set<int> get favoriteIds => _favoriteIds;
  List<Recipe> get favoriteRecipes => _favoriteRecipes;
  List<Recipe> get searchableRecipes => _searchableRecipes;

  // 1. Initialisation (Charger les favoris au démarrage)
  Future<void> loadFavorites() async {
    final prefs = await SharedPreferences.getInstance();
    // Tente de lire la liste d'IDs stockée sous la clé 'favoriteRecipeIds'
    final storedIds = prefs.getStringList('favoriteRecipeIds')?.map((e) => int.parse(e)).toSet() ?? {};
    
    // Met à jour la liste interne privées des IDs favorites avec les données chargées
    _favoriteIds = storedIds;
    // Appelle la méthode privée pour générer la liste complète des objets Recipe favorites
    _updateFavoriteList();
    notifyListeners();
  }

  // 2. Gestion du basculement (toggle) d'un favori
  Future<void> toggleFavorite(Recipe recipe) async {
    // Récupère l'instance de shared_preferences
    final prefs = await SharedPreferences.getInstance();
    
    if (_favoriteIds.contains(recipe.id)) {
      _favoriteIds.remove(recipe.id);
    } else {
      _favoriteIds.add(recipe.id);
    }

    // Sauvegarde la liste des IDs dans SharedPreferences
    await prefs.setStringList('favoriteRecipeIds', _favoriteIds.map((e) => e.toString()).toList());
    
    // Met à jour les listes affichées
    _updateFavoriteList(); 
    notifyListeners();
  }

  // Vérifie si une recette est favorite
  bool isFavorite(int id) {
    return _favoriteIds.contains(id);
  }

  // Fonction interne pour maintenir la liste des recettes favorites à jour
  void _updateFavoriteList() {
    _favoriteRecipes = moroccanRecipes.where((recipe) => _favoriteIds.contains(recipe.id)).toList();
  }

  // 3. Logique de recherche
  void searchRecipes(String query) {
    if (query.isEmpty) {
      _searchableRecipes = moroccanRecipes;
    } else {
      _searchableRecipes = moroccanRecipes
          .where((recipe) => recipe.name.toLowerCase().contains(query.toLowerCase()))
          .toList(); // Convertit le résultat filtré en une liste
    }
    notifyListeners();
  }
}