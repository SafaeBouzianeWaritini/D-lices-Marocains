class Recipe {
  final int id; // identifiant unique (important pour le stockage des favoris)
  final String name;
  final String imageUrl; // Nom du fichier image dans assets/images
  final String ingredients;
  final String instructions;
  bool isFavorite;

  Recipe({
    required this.id,
    required this.name,
    required this.imageUrl,
    required this.ingredients,
    required this.instructions,
    this.isFavorite = false,
  });

  // Méthode pour copier l'objet (utile pour la gestion d'état)
  Recipe copyWith({
    int? id,
    String? name,
    String? imageUrl,
    String? ingredients,
    String? instructions,
    bool? isFavorite,
  }) {
    return Recipe(
      id: id ?? this.id,
      name: name ?? this.name,
      imageUrl: imageUrl ?? this.imageUrl,
      ingredients: ingredients ?? this.ingredients,
      instructions: instructions ?? this.instructions,
      isFavorite: isFavorite ?? this.isFavorite,
    );
  }
}