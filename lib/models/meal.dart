class Meal {
  const Meal({
    required this.id,
    required this.name,
    required this.category,
    required this.area,
    required this.thumbnailUrl,
    required this.tags,
    required this.instructions,
  });

  final String id;
  final String name;
  final String category;
  final String area;
  final String thumbnailUrl;
  final String? tags;
  final String instructions;

  factory Meal.fromJson(Map<String, dynamic> json) {
    return Meal(
      id: json['idMeal']?.toString() ?? '',
      name: json['strMeal']?.toString() ?? 'Unknown',
      category: json['strCategory']?.toString() ?? 'Unknown',
      area: json['strArea']?.toString() ?? 'Unknown',
      thumbnailUrl: json['strMealThumb']?.toString() ?? '',
      tags: json['strTags']?.toString(),
      instructions: json['strInstructions']?.toString() ?? '',
    );
  }
}
