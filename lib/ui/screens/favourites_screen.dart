import 'package:flutter/material.dart';

import '../../models/recipe.dart';
import '../../state/app_scope.dart';
import '../theme.dart';
import '../widgets/recipe_card.dart';
import 'recipe_screen.dart';

class FavouritesScreen extends StatelessWidget {
  const FavouritesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final repo = AppScope.repoOf(context);
    final state = AppScope.stateOf(context);
    final p = Palette.of(context);
    final favourites = repo.recipes
        .where((Recipe r) => state.favourites.contains(r.id))
        .toList();

    return Scaffold(
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.fromLTRB(18, 14, 18, 24),
          children: [
            Text('المفضلة',
                style: TextStyle(
                    fontSize: 21,
                    fontWeight: FontWeight.w700,
                    color: p.ink)),
            const SizedBox(height: 14),
            if (favourites.isEmpty)
              Container(
                padding: const EdgeInsets.all(18),
                decoration: BoxDecoration(
                  color: p.card,
                  borderRadius: BorderRadius.circular(18),
                  border: Border.all(color: p.line),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Icon(Icons.favorite_border, color: p.primary),
                    const SizedBox(height: 10),
                    Text('لسه مفيش وصفات في المفضلة.',
                        style: TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.w600,
                            color: p.ink)),
                    const SizedBox(height: 4),
                    Text('افتحي أي وصفة ودوسي على القلب فوق، وهتلاقيها هنا.',
                        style: TextStyle(
                            fontSize: 13, color: p.muted, height: 1.6)),
                  ],
                ),
              )
            else
              for (final recipe in favourites) ...[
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
