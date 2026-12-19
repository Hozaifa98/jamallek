import 'package:flutter/material.dart';

import '../../models/category.dart';
import '../../state/app_scope.dart';
import '../format.dart';
import '../theme.dart';
import '../widgets/recipe_card.dart';
import 'recipe_screen.dart';

class CategoryScreen extends StatelessWidget {
  final Category category;

  const CategoryScreen({super.key, required this.category});

  @override
  Widget build(BuildContext context) {
    final repo = AppScope.repoOf(context);
    final p = Palette.of(context);
    final recipes = repo.inCategory(category.id);
    final accent = category.accent(Theme.of(context).brightness);

    return Scaffold(
      appBar: AppBar(title: Text(category.name)),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(18, 4, 18, 24),
        children: [
          Row(
            children: [
              Icon(category.icon, color: accent, size: 18),
              const SizedBox(width: 6),
              Text('${recipeCountLabel(recipes.length)} في ${category.name}',
                  style: TextStyle(fontSize: 13, color: p.muted)),
            ],
          ),
          const SizedBox(height: 14),
          if (recipes.isEmpty)
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 40),
              child: Column(
                children: [
                  Icon(Icons.spa_outlined, size: 40, color: p.line),
                  const SizedBox(height: 12),
                  Text('لسه مفيش وصفات في ${category.name}.',
                      textAlign: TextAlign.center,
                      style: TextStyle(fontSize: 14, color: p.muted)),
                ],
              ),
            ),
          for (final recipe in recipes) ...[
            RecipeCard(
              recipe: recipe,
              onTap: () => Navigator.of(context).push(
                MaterialPageRoute(builder: (_) => RecipeScreen(recipe: recipe)),
              ),
            ),
            const SizedBox(height: 10),
          ],
        ],
      ),
    );
  }
}
