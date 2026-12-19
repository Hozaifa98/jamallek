class RecipeIngredient {
  final String id;
  final String quantity;
  final String unit;
  final String? note;

  const RecipeIngredient({
    required this.id,
    required this.quantity,
    required this.unit,
    this.note,
  });

  factory RecipeIngredient.fromJson(Map<String, dynamic> json) =>
      RecipeIngredient(
        id: json['id'] as String,
        quantity: json['quantity'] as String,
        unit: json['unit'] as String,
        note: json['note'] as String?,
      );
}

class Recipe {
  final String id;
  final String categoryId;
  final String title;
  final String hook;
  final List<RecipeIngredient> ingredients;
  final List<String> steps;
  final int minutes;
  final int timesPerWeek;

  /// نص اختياري بيستبدل التسمية المحسوبة (مثلاً «كل شهر» بدل «مرة في الأسبوع»).
  final String? frequency;
  final List<String> warnings;

  const Recipe({
    required this.id,
    required this.categoryId,
    required this.title,
    required this.hook,
    required this.ingredients,
    required this.steps,
    required this.minutes,
    required this.timesPerWeek,
    this.frequency,
    required this.warnings,
  });

  factory Recipe.fromJson(Map<String, dynamic> json) => Recipe(
        id: json['id'] as String,
        categoryId: json['category'] as String,
        title: json['title'] as String,
        hook: json['hook'] as String? ?? '',
        ingredients: (json['ingredients'] as List)
            .map((e) => RecipeIngredient.fromJson(e as Map<String, dynamic>))
            .toList(),
        steps: (json['steps'] as List).cast<String>(),
        minutes: (json['minutes'] as num).toInt(),
        timesPerWeek: (json['timesPerWeek'] as num).toInt(),
        frequency: (json['frequency'] as String?)?.trim().isEmpty ?? true
            ? null
            : (json['frequency'] as String).trim(),
        warnings: (json['warnings'] as List?)?.cast<String>() ?? const [],
      );

  Set<String> get ingredientIds => ingredients.map((i) => i.id).toSet();
}
