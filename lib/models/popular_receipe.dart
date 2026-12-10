class PopularRecipe {
  final String id;
  final String name;
  final String image;

  const PopularRecipe({
    required this.id,
    required this.name,
    required this.image,
  });

  factory PopularRecipe.fromJson(Map<String, dynamic> json) {
    return PopularRecipe(
      id: json['idMeal'] ?? '',
      name: json['strMeal'] ?? '',
      image: json['strMealThumb'] ?? '',
    );
  }
}