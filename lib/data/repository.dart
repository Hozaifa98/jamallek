import 'dart:convert';

import 'package:flutter/services.dart' show rootBundle;

import '../models/ingredient.dart';
import '../models/recipe.dart';

/// كل محتوى التطبيق بيتحمّل من ملفين JSON جوه assets/data.
/// عشان تغيّر المحتوى، مش محتاج تلمس الكود.
class Repository {
  final List<Recipe> recipes;
  final IngredientDictionary dictionary;
  final String safety;

  const Repository({
    required this.recipes,
    required this.dictionary,
    required this.safety,
  });

  static Future<Repository> load() async {
    final recipesRaw = await rootBundle.loadString('assets/data/recipes.json');
    final ingredientsRaw =
        await rootBundle.loadString('assets/data/ingredients.json');

    final recipesJson = jsonDecode(recipesRaw) as Map<String, dynamic>;
    final ingredientsJson = jsonDecode(ingredientsRaw) as Map<String, dynamic>;

    return Repository(
      recipes: (recipesJson['recipes'] as List)
          .map((e) => Recipe.fromJson(e as Map<String, dynamic>))
          .toList(),
      dictionary: IngredientDictionary.fromJson(ingredientsJson),
      safety: recipesJson['safety'] as String? ?? '',
    );
  }

  Recipe? byId(String id) {
    for (final r in recipes) {
      if (r.id == id) return r;
    }
    return null;
  }

  List<Recipe> inCategory(String categoryId) =>
      recipes.where((r) => r.categoryId == categoryId).toList();

  int countIn(String categoryId) =>
      recipes.where((r) => r.categoryId == categoryId).length;

  /// المكونات اللي بتتكرر في الوصفات، للاقتراحات في شاشة البحث.
  List<Ingredient> get popularIngredients {
    final counts = <String, int>{};
    for (final r in recipes) {
      for (final id in r.ingredientIds) {
        counts[id] = (counts[id] ?? 0) + 1;
      }
    }
    final sorted = counts.entries.toList()
      ..sort((a, b) => b.value.compareTo(a.value));
    return sorted
        .map((e) => dictionary.byId(e.key))
        .whereType<Ingredient>()
        .toList();
  }
}
