import 'package:flutter/material.dart';

import '../../models/recipe.dart';
import '../../state/app_scope.dart';
import '../format.dart';
import '../theme.dart';
import '../widgets/recipe_card.dart';
import 'recipe_screen.dart';

/// كل الوصفات في شاشة لوحدها، بنفس كروت الرئيسية.
class AllRecipesScreen extends StatelessWidget {
  final VoidCallback onBack;

  const AllRecipesScreen({super.key, required this.onBack});

  @override
  Widget build(BuildContext context) {
    final repo = AppScope.repoOf(context);
    final p = Palette.of(context);

    return Scaffold(
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.fromLTRB(18, 8, 18, 24),
          children: [
            Row(
              children: [
                IconButton(
                  onPressed: onBack,
                  icon: Icon(Icons.arrow_forward, color: p.ink),
                  tooltip: 'رجوع',
                ),
                const SizedBox(width: 2),
                Text('كل الوصفات',
                    style: TextStyle(
                        fontSize: 19,
                        fontWeight: FontWeight.w700,
                        color: p.ink)),
                const Spacer(),
                Text(recipeCountLabel(repo.recipes.length),
                    style: TextStyle(fontSize: 12.5, color: p.muted)),
              ],
            ),
            const SizedBox(height: 8),
            for (final Recipe recipe in repo.recipes) ...[
              RecipeCard(
                recipe: recipe,
                onTap: () => Navigator.of(context).push(
                  MaterialPageRoute(
                      builder: (_) => RecipeScreen(recipe: recipe)),
                ),
              ),
              const SizedBox(height: 10),
            ],
          ],
        ),
      ),
    );
  }
}
