/// Data shared by any meal, whatever its source.
class Meal {
  final String id, title, area, category, image, instructions;

  const Meal({
    required this.id,
    required this.title,
    required this.area,
    required this.category,
    required this.image,
    required this.instructions,
  });

  String get subtitle => '$category - $area';

  factory Meal.fromApi(Map<String, dynamic> j) => Meal(
        id: j['idMeal'] as String,
        title: j['strMeal'] as String? ?? '',
        area: j['strArea'] as String? ?? '',
        category: j['strCategory'] as String? ?? '',
        image: j['strMealThumb'] as String? ?? '',
        instructions: j['strInstructions'] as String? ?? '',
      );
}

/// A favorite meal (inherits from Meal).
class SavedMeal extends Meal {
  final bool isCooked;

  const SavedMeal({
    required super.id,
    required super.title,
    required super.area,
    required super.category,
    required super.image,
    required super.instructions,
    this.isCooked = false,
  });

  factory SavedMeal.fromMeal(Meal m) => SavedMeal(
      id: m.id,
      title: m.title,
      area: m.area,
      category: m.category,
      image: m.image,
      instructions: m.instructions);

  factory SavedMeal.fromMap(Map<String, Object?> m) => SavedMeal(
      id: m['id'] as String,
      title: m['title'] as String,
      area: m['area'] as String,
      category: m['category'] as String,
      image: m['image'] as String,
      instructions: m['instructions'] as String,
      isCooked: m['is_cooked'] == 1);

  Map<String, Object?> toMap() => {
        'id': id,
        'title': title,
        'area': area,
        'category': category,
        'image': image,
        'instructions': instructions,
        'is_cooked': isCooked ? 1 : 0,
      };

  // Polymorphism: a saved meal also shows its cooking status.
  @override
  String get subtitle =>
      '${super.subtitle}\n${isCooked ? "تم طبخها" : "لم تُطبخ بعد"}';
}
