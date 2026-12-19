import 'package:flutter/material.dart';

import '../../models/category.dart';
import '../../models/recipe.dart';
import '../../state/app_scope.dart';
import '../format.dart';
import '../theme.dart';
import '../widgets/warnings_box.dart';

class RecipeScreen extends StatelessWidget {
  final Recipe recipe;

  const RecipeScreen({super.key, required this.recipe});

  @override
  Widget build(BuildContext context) {
    final repo = AppScope.repoOf(context);
    final state = AppScope.stateOf(context);
    final p = Palette.of(context);
    final category = categoryById(recipe.categoryId);
    final isFavourite = state.isFavourite(recipe.id);

    return Scaffold(
      appBar: AppBar(
        title: Text(category?.name ?? 'وصفة'),
        actions: [
          IconButton(
            tooltip: isFavourite ? 'شيلها من المفضلة' : 'حطيها في المفضلة',
            onPressed: () => state.toggleFavourite(recipe.id),
            icon: Icon(
              isFavourite ? Icons.favorite : Icons.favorite_border,
              color: isFavourite ? p.primary : p.muted,
            ),
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(18, 0, 18, 32),
        children: [
          Text(recipe.title,
              style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.w700,
                  color: p.ink,
                  height: 1.35)),
          const SizedBox(height: 6),
          Text(recipe.hook,
              style: TextStyle(fontSize: 14, color: p.muted, height: 1.6)),
          const SizedBox(height: 14),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              _MetaChip(icon: Icons.schedule, label: minutesLabel(recipe.minutes)),
              _MetaChip(
                  icon: Icons.repeat,
                  label: recipe.frequency ?? timesPerWeekLabel(recipe.timesPerWeek)),
            ],
          ),
          const SizedBox(height: 22),
          _SectionTitle('المكونات'),
          const SizedBox(height: 10),
          Container(
            decoration: BoxDecoration(
              color: p.card,
              borderRadius: BorderRadius.circular(18),
              border: Border.all(color: p.line),
            ),
            child: Column(
              children: [
                for (var i = 0; i < recipe.ingredients.length; i++) ...[
                  _IngredientRow(
                    ingredient: recipe.ingredients[i],
                    name: repo.dictionary.nameOf(recipe.ingredients[i].id),
                  ),
                  if (i != recipe.ingredients.length - 1)
                    Divider(height: 1, indent: 14, endIndent: 14, color: p.line),
                ],
              ],
            ),
          ),
          const SizedBox(height: 22),
          _SectionTitle('الطريقة'),
          const SizedBox(height: 10),
          for (var i = 0; i < recipe.steps.length; i++)
            Padding(
              padding: const EdgeInsets.only(bottom: 14),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    width: 26,
                    height: 26,
                    alignment: Alignment.center,
                    decoration: BoxDecoration(
                      color: p.primary.withValues(alpha: 0.12),
                      shape: BoxShape.circle,
                    ),
                    child: Text(arNum(i + 1),
                        style: TextStyle(
                            fontSize: 12.5,
                            fontWeight: FontWeight.w600,
                            color: p.deep)),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Text(recipe.steps[i],
                        style: TextStyle(
                            fontSize: 14.5, color: p.ink, height: 1.75)),
                  ),
                ],
              ),
            ),
          if (recipe.warnings.isNotEmpty) ...[
            const SizedBox(height: 8),
            WarningsBox(warnings: recipe.warnings),
            const SizedBox(height: 16),
          ],
          SafetyNote(text: repo.safety),
        ],
      ),
    );
  }
}

class _SectionTitle extends StatelessWidget {
  final String text;

  const _SectionTitle(this.text);

  @override
  Widget build(BuildContext context) {
    final p = Palette.of(context);
    return Text(text,
        style: TextStyle(
            fontSize: 17, fontWeight: FontWeight.w600, color: p.ink));
  }
}

class _MetaChip extends StatelessWidget {
  final IconData icon;
  final String label;

  const _MetaChip({required this.icon, required this.label});

  @override
  Widget build(BuildContext context) {
    final p = Palette.of(context);
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 7),
      decoration: BoxDecoration(
        color: p.softBg,
        borderRadius: BorderRadius.circular(30),
        border: Border.all(color: p.line),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 14, color: p.softInk),
          const SizedBox(width: 6),
          Text(label, style: TextStyle(fontSize: 12.5, color: p.softInk)),
        ],
      ),
    );
  }
}

class _IngredientRow extends StatelessWidget {
  final RecipeIngredient ingredient;
  final String name;

  const _IngredientRow({required this.ingredient, required this.name});

  @override
  Widget build(BuildContext context) {
    final p = Palette.of(context);
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
            decoration: BoxDecoration(
              color: p.surface,
              borderRadius: BorderRadius.circular(10),
              border: Border.all(color: p.line),
            ),
            child: Text(ingredientLabel(ingredient.quantity, ingredient.unit),
                style: TextStyle(
                    fontSize: 12.5,
                    fontWeight: FontWeight.w500,
                    color: p.deep)),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(name,
                    style:
                        TextStyle(fontSize: 14.5, color: p.ink, height: 1.5)),
                if (ingredient.note != null)
                  Text(ingredient.note!,
                      style: TextStyle(fontSize: 12, color: p.muted)),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
